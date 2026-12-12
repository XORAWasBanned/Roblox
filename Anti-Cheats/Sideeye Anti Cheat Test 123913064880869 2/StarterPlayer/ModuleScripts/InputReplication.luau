-- Path: StarterPlayer.PlayerModule.ControlModule.InputReplication
local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local v_u_2 = v1.getUserFlag("UserPlayerScriptsCCLIntegrationD")
local v_u_3 = game:GetService("StarterPlayer")
local v_u_4 = UserSettings():GetService("UserGameSettings")
local v_u_5 = game:GetService("Workspace")
local v_u_6 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local v_u_7 = v1.getUserFlag("UserAbilitiesUserInterfaceB")
local v_u_8 = v_u_7 and "ControlState" or "PlayerControlState"
local v_u_9 = {}
v_u_9.__index = v_u_9
function v_u_9._calculatePlayerInputValues(p10) -- name: _calculatePlayerInputValues
	local v11 = p10.Character
	if v11 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end
	local v12 = v11:FindFirstChild("Humanoid")
	if v12 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end
	local v13 = p10:FindFirstChild("InputContexts")
	if v13 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end
	local v14 = v13:FindFirstChild("CharacterContext")
	if v14 == nil then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end
	local v15 = v14.MoveAction
	local v16 = v14:FindFirstChild("RotationAction")
	local v17
	if v16 == nil then
		v17 = false
	else
		v17 = v16:GetState()
	end
	local v18
	if v15 == nil then
		v18 = Vector2.new(0, 0)
	else
		v18 = v15:GetState()
	end
	local v19 = p10:GetCameraState().CFrame.LookVector
	if v18.X ~= v18.X or (v18.Y ~= v18.Y or v18.X == (1 / 0)) or v18.Y == (1 / 0) or (v19.X ~= v19.X or (v19.Y ~= v19.Y or (v19.Z ~= v19.Z or (v19.X == (1 / 0) or v19.Y == (1 / 0)))) or v19.Z == (1 / 0) or v19.Magnitude <= 0) then
		return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false
	end
	if v12 and v12:GetState() ~= Enum.HumanoidStateType.Swimming then
		local v20 = v19.X
		local v21 = v19.Z
		v19 = Vector3.new(v20, 0, v21).Unit
	end
	local v22 = v19:Cross(Vector3.new(0, 1, 0)).Unit
	return v19 * v18.Y + v22 * v18.X, v19, v17
end
function v_u_9.CloneInputsIfAbsent(p23) -- name: CloneInputsIfAbsent
	-- upvalues: (copy) v_u_3
	if not p23:FindFirstChild("InputContexts") then
		local v24 = v_u_3.PlayerModule.InputContexts:Clone()
		v24.CharacterContext.Enabled = true
		v24.CameraContext.Enabled = true
		v24.Parent = p23
	end
end
function v_u_9.FireCustomInputs(p25) -- name: FireCustomInputs
	-- upvalues: (copy) v_u_4
	local v26 = p25:FindFirstChild("InputContexts")
	if v26 then
		local v27 = v26:FindFirstChild("CharacterContext")
		if v27 then
			if v26:FindFirstChild("CameraContext") then
				local v28 = v27:FindFirstChild("RotationAction")
				local v29 = v28 and v28:FindFirstChild("RotationScriptableBinding")
				if v29 then
					v29:Fire(v_u_4.RotationType == Enum.RotationType.CameraRelative)
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_9.SendInputToCCLCharacter(p30) -- name: SendInputToCCLCharacter
	-- upvalues: (copy) v_u_6, (copy) v_u_9
	if p30 then
		local v31 = v_u_6.get(p30)
		local v32 = p30:FindFirstChild("InputContexts")
		if v32 then
			local v33 = v32:FindFirstChild("CharacterContext")
			if v33 then
				for _, v34 in v31:GetAbilities() do
					local v35 = v33:FindFirstChild(v34 .. "Action")
					if not v35 then
						continue
					end
					v31:SendInput(v34, v35:GetState())
				end
				local v36, v37, v38 = v_u_9._calculatePlayerInputValues(p30)
				v31:SendInput("Move", v36)
				v31:SendInput("CameraLookDirection", v37)
				v31:SendInput("CameraRelativeRotation", v38)
			end
		else
			return
		end
	else
		return
	end
end
function v_u_9.SendInputToHumanoidForServerAuth(p39) -- name: SendInputToHumanoidForServerAuth
	-- upvalues: (copy) v_u_9
	local v40 = p39.Character
	if v40 == nil then
		return
	else
		local v41 = v40:FindFirstChild("Humanoid")
		if v41 == nil then
			return
		else
			local v42 = p39:FindFirstChild("InputContexts")
			if v42 == nil then
				return
			else
				local v43 = v42:FindFirstChild("CharacterContext")
				if v43 ~= nil then
					local v44 = v43.JumpAction
					local v45, v46, v47 = v_u_9._calculatePlayerInputValues(p39)
					v41:Move(v45)
					v41.AutoRotate = not v47
					if v47 and (v41.SeatPart == nil and (v41.RootPart ~= nil and not (v41.Sit or v41.RootPart:IsGrounded()))) then
						v41.RootPart.CFrame = CFrame.new(v41.RootPart.CFrame.Position, v41.RootPart.CFrame.Position + v46)
					end
					local v48
					if v44 == nil then
						v48 = false
					else
						v48 = v44:GetState()
					end
					v41.Jump = v48
				end
			end
		end
	end
end
function v_u_9.setupPlayerControlState(p49) -- name: setupPlayerControlState
	p49:AddVector3Field("Move", Vector3.new(0, 0, 0), 1)
	p49:AddBoolField("Jump", false)
	p49:AddBoolField("RotateToLookDirection", false)
	p49:AddUnitVector3Field("LookDirection", Vector3.new(0, 0, 1))
end
function v_u_9.watchForPlayerControlState(p50) -- name: watchForPlayerControlState
	-- upvalues: (copy) v_u_8, (copy) v_u_9
	local function v55(p51) -- name: watchCharacter
		-- upvalues: (ref) v_u_8, (ref) v_u_9
		local function v53(p52) -- name: onPCSAdded
			-- upvalues: (ref) v_u_8, (ref) v_u_9
			if p52:IsA(v_u_8) then
				v_u_9.setupPlayerControlState(p52)
			end
		end
		local v54 = p51:FindFirstChildOfClass(v_u_8)
		if v54 then
			v_u_9.setupPlayerControlState(v54)
		end
		p51.ChildAdded:Connect(v53)
	end
	if p50.Character then
		local v56 = p50.Character
		local function v58(p57) -- name: onPCSAdded
			-- upvalues: (ref) v_u_8, (ref) v_u_9
			if p57:IsA(v_u_8) then
				v_u_9.setupPlayerControlState(p57)
			end
		end
		local v59 = v56:FindFirstChildOfClass(v_u_8)
		if v59 then
			v_u_9.setupPlayerControlState(v59)
		end
		v56.ChildAdded:Connect(v58)
	end
	p50.CharacterAdded:Connect(v55)
end
function v_u_9.createPlayerControlState(p_u_60) -- name: createPlayerControlState
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_9
	local function v63(p61) -- name: createForCharacter
		-- upvalues: (ref) v_u_7, (ref) v_u_8, (copy) p_u_60, (ref) v_u_9
		if v_u_7 then
			if p61:FindFirstChildOfClass(v_u_8) then
				return
			end
		elseif p61:FindFirstChild(v_u_8) then
			return
		end
		local v62 = Instance.new(v_u_8)
		v62.Owner = p_u_60
		v62.Parent = p61
		v_u_9.setupPlayerControlState(v62)
	end
	if p_u_60.Character then
		local v64 = p_u_60.Character
		local v65
		if v_u_7 then
			if v64:FindFirstChildOfClass(v_u_8) then
				p_u_60.CharacterAdded:Connect(v63)
				return
			end
			v65 = Instance.new(v_u_8)
			v65.Owner = p_u_60
			v65.Parent = v64
			v_u_9.setupPlayerControlState(v65)
		else
			if v64:FindFirstChild(v_u_8) then
				p_u_60.CharacterAdded:Connect(v63)
				return
			end
			v65 = Instance.new(v_u_8)
			v65.Owner = p_u_60
			v65.Parent = v64
			v_u_9.setupPlayerControlState(v65)
		end
		p_u_60.CharacterAdded:Connect(v63)
	else
		p_u_60.CharacterAdded:Connect(v63)
	end
end
function v_u_9.writeInputToPCS(p66, p67) -- name: writeInputToPCS
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6
	local v68 = p67.data
	local v69 = p66.Character
	if v69 then
		local v70
		if v_u_7 then
			v70 = v69:FindFirstChildOfClass(v_u_8)
		else
			v70 = v69:FindFirstChild(v_u_8)
		end
		if v70 then
			if p67.humanoid then
				local v71 = v68.controlModule.isJumping
				local v72 = v68.controlModule.worldMoveVector
				local v73 = v_u_4.RotationType == Enum.RotationType.CameraRelative
				local v74 = v_u_5.CurrentCamera and v_u_5.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
				local v75 = v74.X
				local v76 = v74.Z
				local v77 = Vector3.new(v75, 0, v76)
				local v78 = {
					["Move"] = v72,
					["RotateToLookDirection"] = v73,
					["LookDirection"] = v77.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v77.Unit
				}
				if not (v_u_2 and v_u_6.get(p66):isEnabled()) then
					v78.Jump = v71
				end
				v70:UpdateFields(v78)
			end
		else
			return
		end
	else
		return
	end
end
function v_u_9.processPCSInputs(p79) -- name: processPCSInputs
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	local v80 = p79.Character
	if v80 == nil then
		return
	else
		local v81 = v80:FindFirstChild("Humanoid")
		if v81 == nil then
			return
		else
			local v82
			if v_u_7 then
				v82 = v80:FindFirstChildOfClass(v_u_8)
			else
				v82 = v80:FindFirstChild(v_u_8)
			end
			if v82 ~= nil then
				local v83 = v82:GetState()
				local v84 = v83.Move
				local v85 = v83.Jump
				local v86 = v83.RotateToLookDirection
				local v87 = v83.LookDirection
				if v84 then
					v81:Move(v84)
				end
				v81.AutoRotate = not v86
				if v86 and (v87 ~= nil and (v81.RootPart ~= nil and (not v81.Sit and (v81.SeatPart == nil and not v81.RootPart:IsGrounded())))) then
					v81.RootPart.CFrame = CFrame.new(v81.RootPart.CFrame.Position, v81.RootPart.CFrame.Position + v87)
				end
				v81.Jump = v85 or false
			end
		end
	end
end
return v_u_9