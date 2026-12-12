-- Path: StarterPlayer.PlayerModule.ControlModule
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = game:GetService("GuiService")
local v_u_6 = game:GetService("Workspace")
local v_u_7 = game:GetService("StarterPlayer")
local v_u_8 = UserSettings():GetService("UserGameSettings")
local v_u_9 = game:GetService("VRService")
local v_u_10 = game:GetService("ContextActionService")
local v11 = require(script.Parent:WaitForChild("CommonUtils"))
local v12 = v11.get("FlagUtil")
local v_u_13 = v12.getUserFlag("UserVRFixCameraCloseArticulation")
local v_u_14 = v12.getUserFlag("UserPlayerScriptsCCLIntegrationD")
local v_u_15 = v12.getUserFlag("UserPlayerScriptsBindActivateOnIAS")
local v_u_16 = v12.getUserFlag("UserPlayerScriptsPlayerControlState2")
local v_u_17 = v12.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local v_u_18 = v12.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove")
local v_u_19 = v12.getUserFlag("UserPlayerScriptsSupportMicroGamepad")
local v_u_20 = v12.getUserFlag("UserAbilitiesUserInterfaceC")
local v_u_21 = v12.getUserFlag("UserPSUseBindToAnimation")
local v_u_22 = v12.getUserFlag("UserServerAuthorityDontSetAutoRotate")
local v_u_23 = require(script:WaitForChild("ActionController"))
local v_u_24
if v_u_14 or v_u_16 then
	v_u_24 = require(script:WaitForChild("InputReplication"))
else
	v_u_24 = nil
end
local v_u_25
if v_u_14 then
	v_u_25 = require(script:WaitForChild("InputSlots"))
else
	v_u_25 = nil
end
local v_u_26
if v_u_3:IsClient() then
	v_u_26 = require(script:WaitForChild("DynamicThumbstick"))
else
	v_u_26 = nil
end
local v_u_27 = require(script:WaitForChild("ClassicThumbstick"))
local v_u_28 = require(script:WaitForChild("ClickToMoveController"))
local v_u_29 = require(script:WaitForChild("TouchJump"))
local v_u_30
if v_u_14 then
	v_u_30 = require(script:WaitForChild("TouchAbilities"))
else
	v_u_30 = nil
end
local v_u_31 = require(script:WaitForChild("VehicleController"))
local v_u_32, v_u_33
if v_u_14 then
	v_u_32 = require(script:WaitForChild("AvatarAbilitiesInterface"))
	v_u_33 = v_u_32.get(v_u_2.LocalPlayer)
else
	v_u_33 = nil
	v_u_32 = nil
end
local v_u_34 = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction")
local _ = Enum.ContextActionPriority.Medium.Value
local v_u_35 = v11.get("VRFirstPersonState")
local v_u_36 = {
	[Enum.TouchMovementMode.DPad] = v_u_26,
	[Enum.DevTouchMovementMode.DPad] = v_u_26,
	[Enum.TouchMovementMode.Thumbpad] = v_u_26,
	[Enum.DevTouchMovementMode.Thumbpad] = v_u_26,
	[Enum.TouchMovementMode.Thumbstick] = v_u_27,
	[Enum.DevTouchMovementMode.Thumbstick] = v_u_27,
	[Enum.TouchMovementMode.DynamicThumbstick] = v_u_26,
	[Enum.DevTouchMovementMode.DynamicThumbstick] = v_u_26,
	[Enum.TouchMovementMode.ClickToMove] = v_u_28,
	[Enum.DevTouchMovementMode.ClickToMove] = v_u_28,
	[Enum.TouchMovementMode.Default] = v_u_26,
	[Enum.ComputerMovementMode.Default] = v_u_23,
	[Enum.ComputerMovementMode.KeyboardMouse] = v_u_23,
	[Enum.DevComputerMovementMode.KeyboardMouse] = v_u_23,
	[Enum.DevComputerMovementMode.Scriptable] = nil,
	[Enum.ComputerMovementMode.ClickToMove] = v_u_28,
	[Enum.DevComputerMovementMode.ClickToMove] = v_u_28
}
function v_u_1.new() -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_31, (copy) v_u_8, (copy) v_u_14, (ref) v_u_33, (copy) v_u_5, (copy) v_u_4, (copy) v_u_15, (copy) v_u_10
	local v37 = v_u_1
	local v_u_38 = setmetatable({}, v37)
	if v_u_3:IsServer() then
		return v_u_38
	end
	v_u_38.controllers = {}
	v_u_38.activeControlModule = nil
	v_u_38.activeController = nil
	v_u_38.touchJumpController = nil
	v_u_38.touchAbilitiesController = nil
	v_u_38.moveFunction = v_u_2.LocalPlayer.Move
	v_u_38.humanoid = nil
	v_u_38.controlsEnabled = true
	v_u_38.enabled = false
	v_u_38.humanoidSeatedConn = nil
	v_u_38.vehicleController = nil
	v_u_38.touchControlFrame = nil
	v_u_38.currentTorsoAngle = 0
	v_u_38.inputMoveVector = Vector3.new(0, 0, 0)
	v_u_38.renderedRotationOverride = nil
	v_u_38.vehicleController = v_u_31.new()
	v_u_2.LocalPlayer.CharacterAdded:Connect(function(p39)
		-- upvalues: (copy) v_u_38
		v_u_38:OnCharacterAdded(p39)
	end)
	v_u_2.LocalPlayer.CharacterRemoving:Connect(function(p40)
		-- upvalues: (copy) v_u_38
		v_u_38:OnCharacterRemoving(p40)
	end)
	if v_u_2.LocalPlayer.Character then
		v_u_38:OnCharacterAdded(v_u_2.LocalPlayer.Character)
	end
	v_u_8:GetPropertyChangedSignal("TouchMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
	end)
	v_u_2.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
	end)
	v_u_8:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
	end)
	v_u_2.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
	end)
	if v_u_14 then
		v_u_33:GetEnabledChangedSignal():Connect(function()
			-- upvalues: (copy) v_u_38
			v_u_38:UpdateAbilitiesControllers()
		end)
	end
	v_u_38.playerGui = nil
	v_u_38.touchGui = nil
	v_u_38.playerGuiAddedConn = nil
	v_u_5:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
		v_u_38:UpdateActiveControlModuleEnabled()
	end)
	v_u_4:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		-- upvalues: (copy) v_u_38
		v_u_38:UpdateMovementMode()
	end)
	v_u_38.playerGui = v_u_2.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not v_u_38.playerGui then
		v_u_38.playerGuiAddedConn = v_u_2.LocalPlayer.ChildAdded:Connect(function(p41)
			-- upvalues: (copy) v_u_38
			if p41:IsA("PlayerGui") then
				v_u_38.playerGui = p41
				v_u_38.playerGuiAddedConn:Disconnect()
				v_u_38.playerGuiAddedConn = nil
				v_u_38:UpdateMovementMode()
			end
		end)
	end
	if v_u_15 then
		v_u_10:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
	end
	return v_u_38
end
local function v_u_47(p42) -- name: _fireCustomInputs
	-- upvalues: (copy) v_u_8
	local v43 = p42:FindFirstChild("InputContexts")
	if v43 == nil then
		return
	else
		local v44 = v43:FindFirstChild("CharacterContext")
		if v44 ~= nil then
			local v45 = v44:FindFirstChild("RotationAction")
			local v46 = v45 and v45:FindFirstChild("RotationScriptableBinding")
			if v46 then
				v46:Fire(v_u_8.RotationType == Enum.RotationType.CameraRelative)
			end
		end
	end
end
function v_u_1.restoreSimulatedRotation(p48) -- name: restoreSimulatedRotation
	local v49 = p48.renderedRotationOverride
	if v49 ~= nil then
		if v49.rootPart.Parent ~= nil then
			v49.rootPart.CFrame = CFrame.new(v49.rootPart.CFrame.Position) * v49.simulatedRotation
		end
		p48.renderedRotationOverride = nil
	end
end
function v_u_1.applyRenderedRotation(p50) -- name: applyRenderedRotation
	-- upvalues: (copy) v_u_6
	local v51 = v_u_6.CurrentCamera
	local v52 = p50.humanoid
	local v53
	if v52 then
		v53 = v52.RootPart
	else
		v53 = v52
	end
	if v51 == nil or (v53 == nil or (v52.Sit or (v52.SeatPart ~= nil or (v53:IsGrounded() or v52:GetState() == Enum.HumanoidStateType.Swimming)))) then
		return
	else
		local v54 = v51.CFrame.LookVector
		local v55 = v54.X
		local v56 = v54.Z
		local v57 = Vector3.new(v55, 0, v56)
		if v57.Magnitude >= 0.001 then
			if p50.renderedRotationOverride ~= nil and p50.renderedRotationOverride.rootPart ~= v53 then
				p50:restoreSimulatedRotation()
			end
			if p50.renderedRotationOverride == nil then
				p50.renderedRotationOverride = {
					["rootPart"] = v53,
					["simulatedRotation"] = v53.CFrame.Rotation
				}
			end
			local v58 = v53.CFrame.Position
			v53.CFrame = CFrame.lookAt(v58, v58 + v57)
		end
	end
end
local function v_u_61(p59) -- name: _cloneInputs
	-- upvalues: (copy) v_u_7
	local v60 = v_u_7.PlayerModule.InputContexts:Clone()
	v60.CharacterContext.Enabled = true
	v60.CameraContext.Enabled = true
	v60.Parent = p59
end
function v_u_1.InitializeServerAuthority(p_u_62) -- name: InitializeServerAuthority
	-- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_2, (copy) v_u_24, (copy) v_u_7, (copy) v_u_61, (copy) v_u_16, (copy) v_u_17, (ref) v_u_32, (copy) v_u_21, (copy) v_u_22, (copy) v_u_47, (copy) v_u_8, (ref) v_u_33
	if v_u_3:IsServer() then
		if v_u_14 then
			for _, v63 in v_u_2:GetPlayers() do
				v_u_24.CloneInputsIfAbsent(v63)
			end
			v_u_2.PlayerAdded:Connect(v_u_24.CloneInputsIfAbsent)
		else
			for _, v64 in v_u_2:GetPlayers() do
				local v65 = v_u_7.PlayerModule.InputContexts:Clone()
				v65.CharacterContext.Enabled = true
				v65.CameraContext.Enabled = true
				v65.Parent = v64
			end
			v_u_2.PlayerAdded:Connect(v_u_61)
		end
		if v_u_16 then
			for _, v66 in v_u_2:GetPlayers() do
				v_u_24.createPlayerControlState(v66)
			end
			v_u_2.PlayerAdded:Connect(v_u_24.createPlayerControlState)
		end
		if v_u_14 and v_u_17 then
			for _, v67 in v_u_2:GetPlayers() do
				v_u_32.get(v67)
			end
			v_u_2.PlayerAdded:Connect(function(p68)
				-- upvalues: (ref) v_u_32
				v_u_32.get(p68)
			end)
		end
		if v_u_21 then
			v_u_3:BindToAnimation(function(p69)
				-- upvalues: (ref) v_u_2, (copy) p_u_62
				for _, v70 in v_u_2:GetPlayers() do
					p_u_62:ProcessInputs(v70, p69)
				end
			end, Enum.StepFrequency.Hz60)
		else
			v_u_3:BindToSimulation(function(p71)
				-- upvalues: (ref) v_u_2, (copy) p_u_62
				for _, v72 in v_u_2:GetPlayers() do
					p_u_62:ProcessInputs(v72, p71)
				end
			end, Enum.StepFrequency.Hz60)
		end
	else
		if v_u_16 then
			v_u_24.watchForPlayerControlState(v_u_2.LocalPlayer)
		end
		if v_u_22 then
			v_u_3.PreAnimation:Connect(function()
				-- upvalues: (copy) p_u_62
				p_u_62:restoreSimulatedRotation()
			end)
		end
		v_u_3:BindToRenderStep("CameraInput", Enum.RenderPriority.Last.Value, function()
			-- upvalues: (ref) v_u_16, (ref) v_u_24, (ref) v_u_2, (copy) p_u_62, (ref) v_u_14, (ref) v_u_47, (ref) v_u_22, (ref) v_u_8, (ref) v_u_33
			if v_u_16 then
				v_u_24.writeInputToPCS(v_u_2.LocalPlayer, p_u_62)
			elseif v_u_14 then
				v_u_24.FireCustomInputs(v_u_2.LocalPlayer)
			else
				v_u_47(v_u_2.LocalPlayer)
			end
			if v_u_22 and (v_u_8.RotationType == Enum.RotationType.CameraRelative and not (v_u_14 and v_u_33:isEnabled())) then
				p_u_62:applyRenderedRotation()
			end
		end)
		if v_u_21 then
			v_u_3:BindToAnimation(function(p73)
				-- upvalues: (copy) p_u_62, (ref) v_u_2
				p_u_62:ProcessInputs(v_u_2.LocalPlayer, p73)
			end, Enum.StepFrequency.Hz60)
		else
			v_u_3:BindToSimulation(function(p74)
				-- upvalues: (copy) p_u_62, (ref) v_u_2
				p_u_62:ProcessInputs(v_u_2.LocalPlayer, p74)
			end, Enum.StepFrequency.Hz60)
		end
	end
	if p_u_62.data and p_u_62.data.eventBus then
		p_u_62.data.isServerAuthority = true
		p_u_62.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true)
	end
end
function v_u_1.GetEstimatedVRTorsoFrame(p75) -- name: GetEstimatedVRTorsoFrame
	-- upvalues: (copy) v_u_9
	local v76 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
	local _, v77, _ = v76:ToEulerAnglesYXZ()
	local v78 = -v77
	if v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
		local v79 = v_u_9:GetUserCFrame(Enum.UserCFrame.LeftHand)
		local v80 = v_u_9:GetUserCFrame(Enum.UserCFrame.RightHand)
		local v81 = v76.Position - v79.Position
		local v82 = v76.Position - v80.Position
		local v83 = v81.X
		local v84 = v81.Z
		local v85 = -math.atan2(v83, v84)
		local v86 = v82.X
		local v87 = v82.Z
		local v88 = (-math.atan2(v86, v87) - v85 + 12.566370614359172) % 6.283185307179586
		if v88 > 3.141592653589793 then
			v88 = v88 - 6.283185307179586
		end
		local v89 = (v85 + v88 / 2 + 12.566370614359172) % 6.283185307179586
		if v89 > 3.141592653589793 then
			v89 = v89 - 6.283185307179586
		end
		local v90 = (v78 - p75.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
		if v90 > 3.141592653589793 then
			v90 = v90 - 6.283185307179586
		end
		local v91 = (v89 - p75.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
		if v91 > 3.141592653589793 then
			v91 = v91 - 6.283185307179586
		end
		local v92
		if v91 > -1.5707963267948966 then
			v92 = v91 < 1.5707963267948966
		else
			v92 = false
		end
		if not v92 then
			v91 = v90
		end
		local v93 = math.min(v91, v90)
		local v94 = math.max(v91, v90)
		local v95 = 0
		if v93 > 0 then
			v94 = v93
		elseif v94 >= 0 then
			v94 = v95
		end
		p75.currentTorsoAngle = v94 + p75.currentTorsoAngle
	else
		p75.currentTorsoAngle = v78
	end
	return CFrame.new(v76.Position) * CFrame.fromEulerAnglesYXZ(0, -p75.currentTorsoAngle, 0)
end
function v_u_1.GetActiveController(p96) -- name: GetActiveController
	return p96.activeController
end
function v_u_1.UpdateAbilitiesControllers(p97) -- name: UpdateAbilitiesControllers
	-- upvalues: (copy) v_u_4, (copy) v_u_28, (copy) v_u_27, (ref) v_u_26, (ref) v_u_33, (copy) v_u_29, (copy) v_u_30
	local v98 = p97.enabled and p97.touchControlFrame
	if v98 then
		if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
			v98 = (p97.activeControlModule == v_u_28 or p97.activeControlModule == v_u_27) and true or p97.activeControlModule == v_u_26
		else
			v98 = false
		end
	end
	local v99
	if v98 then
		v99 = not v_u_33:isEnabled()
	else
		v99 = v98
	end
	if v98 then
		v98 = v_u_33:isEnabled()
	end
	if v99 then
		if not p97.controllers[v_u_29] then
			p97.controllers[v_u_29] = v_u_29.new(p97.data)
		end
		p97.touchJumpController = p97.controllers[v_u_29]
		p97.touchJumpController:Enable(true, p97.touchControlFrame)
	elseif p97.touchJumpController then
		p97.touchJumpController:Enable(false)
	end
	if v98 then
		if not p97.controllers[v_u_30] then
			p97.controllers[v_u_30] = v_u_30.new(p97.touchControlFrame)
		end
		p97.touchAbilitiesController = p97.controllers[v_u_30]
		p97.touchAbilitiesController:Enable(true)
	elseif p97.touchAbilitiesController then
		p97.touchAbilitiesController:Enable(false)
	end
end
function v_u_1.UpdateActiveControlModuleEnabled(p_u_100) -- name: UpdateActiveControlModuleEnabled
	-- upvalues: (copy) v_u_14, (ref) v_u_33, (copy) v_u_2, (copy) v_u_4, (copy) v_u_28, (copy) v_u_27, (ref) v_u_26, (copy) v_u_29, (copy) v_u_5
	local function v101()
		-- upvalues: (ref) v_u_14, (copy) p_u_100, (ref) v_u_33, (ref) v_u_2
		if v_u_14 then
			p_u_100.enabled = false
		end
		p_u_100.activeController:Enable(false)
		if v_u_14 then
			p_u_100:UpdateAbilitiesControllers()
		elseif p_u_100.touchJumpController then
			p_u_100.touchJumpController:Enable(false)
		end
		if p_u_100.moveFunction and not (v_u_14 and v_u_33:isEnabled()) then
			p_u_100.moveFunction(v_u_2.LocalPlayer, Vector3.new(0, 0, 0), true)
		end
	end
	local function v102()
		-- upvalues: (ref) v_u_14, (copy) p_u_100, (ref) v_u_4, (ref) v_u_28, (ref) v_u_27, (ref) v_u_26, (ref) v_u_29, (ref) v_u_2
		if v_u_14 then
			p_u_100.enabled = true
			p_u_100:UpdateAbilitiesControllers()
		elseif p_u_100.touchControlFrame and (v_u_4.PreferredInput == Enum.PreferredInput.Touch and (p_u_100.activeControlModule == v_u_28 or (p_u_100.activeControlModule == v_u_27 or p_u_100.activeControlModule == v_u_26))) then
			if not p_u_100.controllers[v_u_29] then
				p_u_100.controllers[v_u_29] = v_u_29.new(p_u_100.data)
			end
			p_u_100.touchJumpController = p_u_100.controllers[v_u_29]
			p_u_100.touchJumpController:Enable(true, p_u_100.touchControlFrame)
		elseif p_u_100.touchJumpController then
			p_u_100.touchJumpController:Enable(false)
		end
		if p_u_100.activeControlModule == v_u_28 then
			p_u_100.activeController:Enable(true, v_u_2.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, p_u_100.touchJumpController)
			return
		elseif p_u_100.touchControlFrame then
			p_u_100.activeController:Enable(true, p_u_100.touchControlFrame)
		else
			p_u_100.activeController:Enable(true)
		end
	end
	if p_u_100.activeController then
		if p_u_100.controlsEnabled then
			if v_u_5.TouchControlsEnabled or (v_u_4.PreferredInput ~= Enum.PreferredInput.Touch or p_u_100.activeControlModule ~= v_u_28 and (p_u_100.activeControlModule ~= v_u_27 and p_u_100.activeControlModule ~= v_u_26)) then
				v102()
			else
				v101()
			end
		else
			v101()
			return
		end
	else
		return
	end
end
function v_u_1.Enable(p103, p104) -- name: Enable
	local v105 = p104 == nil and true or p104
	if p103.controlsEnabled == v105 then
		return
	else
		p103.controlsEnabled = v105
		if p103.activeController then
			p103:UpdateActiveControlModuleEnabled()
		end
	end
end
function v_u_1.Disable(p106) -- name: Disable
	p106:Enable(false)
end
function v_u_1.SelectComputerMovementModule(_) -- name: SelectComputerMovementModule
	-- upvalues: (copy) v_u_19, (copy) v_u_4, (copy) v_u_23, (copy) v_u_2, (copy) v_u_8, (copy) v_u_28, (copy) v_u_36
	local v_u_107 = false
	if v_u_19 then
		local function v108()
			-- upvalues: (ref) v_u_107, (ref) v_u_4
			v_u_107 = v_u_4.PreferredInput == Enum.PreferredInput.MicroGamepad
		end
		pcall(v108)
	end
	if v_u_4.PreferredInput == Enum.PreferredInput.KeyboardAndMouse or (v_u_4.PreferredInput == Enum.PreferredInput.Gamepad or v_u_107) then
		local v109 = v_u_23
		local v110 = v_u_2.LocalPlayer.DevComputerMovementMode
		if v110 == Enum.DevComputerMovementMode.UserChoice then
			if v_u_8.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
				v109 = v_u_28
			end
		else
			v109 = v_u_36[v110]
			if not v109 and v110 ~= Enum.DevComputerMovementMode.Scriptable then
				warn("No character control module is associated with DevComputerMovementMode ", v110)
			end
		end
		if v109 then
			return v109, true
		elseif v110 == Enum.DevComputerMovementMode.Scriptable then
			return nil, true
		else
			return nil, false
		end
	else
		return nil, false
	end
end
function v_u_1.SelectTouchModule(_) -- name: SelectTouchModule
	-- upvalues: (copy) v_u_2, (copy) v_u_36, (copy) v_u_8
	local v111 = v_u_2.LocalPlayer.DevTouchMovementMode
	local v112
	if v111 == Enum.DevTouchMovementMode.UserChoice then
		v112 = v_u_36[v_u_8.TouchMovementMode]
	else
		if v111 == Enum.DevTouchMovementMode.Scriptable then
			return nil, true
		end
		v112 = v_u_36[v111]
	end
	return v112, true
end
function v_u_1.calculateRawMoveVector(p113, p114, p115) -- name: calculateRawMoveVector
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_34
	local v116 = v_u_6.CurrentCamera
	if not v116 then
		return p115
	end
	local v117 = v116.CFrame
	if v_u_9.VREnabled and p114.RootPart then
		local v118 = p113:GetEstimatedVRTorsoFrame()
		if (v116.Focus.Position - v117.Position).Magnitude < 3 then
			v117 = v117 * v118
		else
			v117 = v116.CFrame * (v118.Rotation + v118.Position * v116.HeadScale)
		end
	end
	if p114:GetState() ~= Enum.HumanoidStateType.Swimming then
		local _, _, _, v123, v120, v121, _, _, v122, _, _, v123 = v117:GetComponents()
		if v122 >= 1 or v122 <= -1 then
			v121 = -v120 * math.sign(v122)
		end
		local v124 = v123 * v123 + v121 * v121
		local v125 = math.sqrt(v124)
		local v126 = (v123 * p115.X + v121 * p115.Z) / v125
		local v127 = (v123 * p115.Z - v121 * p115.X) / v125
		return Vector3.new(v126, 0, v127)
	end
	if not v_u_9.VREnabled then
		return v117:VectorToWorldSpace(p115)
	end
	local v128 = p115.X
	local v129 = p115.Z
	local v130 = Vector3.new(v128, 0, v129)
	if v130.Magnitude < 0.01 then
		return Vector3.new(0, 0, 0)
	end
	local v131 = not (v_u_34 and v_u_34.Enabled) and 0 or -v_u_34:GetState().Y / 2.31
	local v132 = -v130.X
	local v133 = -v130.Z
	local v134 = math.atan2(v132, v133)
	local _, v135, _ = v117:ToEulerAnglesYXZ()
	local v136 = v134 + v135
	return CFrame.fromEulerAnglesYXZ(v131, v136, 0).LookVector
end
function v_u_1.initialize(p137, p138) -- name: initialize
	-- upvalues: (copy) v_u_23, (copy) v_u_14, (copy) v_u_25
	p137.data = p138
	p137:UpdateMovementMode()
	v_u_23.initializeActions(p137.data)
	if v_u_14 then
		v_u_25.setupSlotActions(p137.data.player, p137.data.isServerAuthority)
	end
end
function v_u_1.Update(p139, p140, p141) -- name: Update
	-- upvalues: (copy) v_u_23, (copy) v_u_9
	local v142 = p140.player
	assert(v142)
	local v143 = p140.character
	assert(v143)
	if p139.humanoid then
		local v144 = p140.controlModule
		if p140.playerModule.ControlModule.Enabled then
			v_u_23.initializeActions(p140)
			if p139.activeController and (p139.activeController.enabled and p139.humanoid) then
				v_u_23.update(p140)
				p139:GetClickToMoveController():Update(p140, p141)
				local v145 = p140.controlModule.moveVector.X
				local v146 = -p140.controlModule.moveVector.Y
				local v147 = Vector3.new(v145, 0, v146)
				if p139.vehicleController then
					local v148
					v147, v148 = p139.vehicleController:Update(v147, true)
					_ = v148
				end
				local v149 = p139:calculateRawMoveVector(p139.humanoid, v147)
				p139.inputMoveVector = v149
				if v_u_9.VREnabled then
					v149 = p139:updateVRMoveVector(v149)
				end
				v144.worldMoveVector = v149
				p139:characterMove(p140)
			end
		else
			v144.isJumping = false
			v144.moveVector = Vector2.new()
			v144.worldMoveVector = Vector3.new()
			v_u_23.update(p140)
			p139.inputMoveVector = Vector3.new()
			if p139.vehicleController then
				p139.vehicleController:Update(Vector3.new(), true)
			end
			p139:characterMove(p140)
		end
	else
		return
	end
end
function v_u_1.characterMove(p150, p151) -- name: characterMove
	-- upvalues: (copy) v_u_16, (copy) v_u_14, (ref) v_u_33, (copy) v_u_24, (copy) v_u_2, (copy) v_u_18
	local v152 = p151.controlModule
	if v_u_16 then
		if not p151.isServerAuthority then
			if v_u_14 and v_u_33:isEnabled() then
				v_u_24.writeInputToPCS(v_u_2.LocalPlayer, p150)
			else
				p150.moveFunction(v_u_2.LocalPlayer, v152.worldMoveVector, false)
				p150.humanoid.Jump = v152.isJumping
			end
		end
	elseif not (v_u_18 and p151.isServerAuthority or v_u_14 and v_u_33:isEnabled()) then
		p150.moveFunction(v_u_2.LocalPlayer, v152.worldMoveVector, false)
		p150.humanoid.Jump = v152.isJumping
	end
end
function v_u_1.updateVRMoveVector(p153, p154) -- name: updateVRMoveVector
	-- upvalues: (copy) v_u_13, (copy) v_u_35, (copy) v_u_9
	local v155 = workspace.CurrentCamera
	local v156 = v155.Focus.Position - v155.CFrame.Position
	local v157
	if v_u_13 then
		v157 = v_u_35.inFirstPerson
	else
		v157 = v156.Magnitude < 5
	end
	if p154.Magnitude ~= 0 or (not v157 or (not v_u_9.AvatarGestures or (not p153.humanoid or p153.humanoid.Sit))) then
		return p154
	end
	local v158 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
	local v159 = v158.Rotation + v158.Position * v155.HeadScale
	local v160 = -0.7 * p153.humanoid.RootPart.Size.Y / 2
	local v161 = (v155.CFrame * v159 * CFrame.new(0, v160, 0)).Position - p153.humanoid.RootPart.CFrame.Position
	local v162 = v161.x
	local v163 = v161.z
	local v164 = Vector3.new(v162, 0, v163)
	if v_u_13 then
		local v165 = (v155.Focus.Position - v155.CFrame.Position).Magnitude
		local v166 = 4 * v155.HeadScale
		if math.max(v166, 1) < v165 then
			return p154
		end
	end
	return v164
end
function v_u_1.OnHumanoidSeated(p167, p168, p169) -- name: OnHumanoidSeated
	if p168 then
		if p169 and p169:IsA("VehicleSeat") then
			if not p167.vehicleController then
				p167.vehicleController = p167.vehicleController.new()
			end
			p167.vehicleController:Enable(true, p169)
			return
		end
	elseif p167.vehicleController then
		p167.vehicleController:Enable(false, p169)
	end
end
function v_u_1.OnCharacterAdded(p_u_170, p171) -- name: OnCharacterAdded
	p_u_170.humanoid = p171:FindFirstChildOfClass("Humanoid")
	while not p_u_170.humanoid do
		p171.ChildAdded:wait()
		p_u_170.humanoid = p171:FindFirstChildOfClass("Humanoid")
	end
	if p_u_170.humanoidSeatedConn then
		p_u_170.humanoidSeatedConn:Disconnect()
		p_u_170.humanoidSeatedConn = nil
	end
	p_u_170.humanoidSeatedConn = p_u_170.humanoid.Seated:Connect(function(p172, p173)
		-- upvalues: (copy) p_u_170
		p_u_170:OnHumanoidSeated(p172, p173)
	end)
	p_u_170:UpdateMovementMode()
end
function v_u_1.OnCharacterRemoving(p174, _) -- name: OnCharacterRemoving
	p174.humanoid = nil
	p174:UpdateMovementMode()
end
function v_u_1.UpdateTouchGuiVisibility(p175) -- name: UpdateTouchGuiVisibility
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v176 = p175.humanoid and v_u_5.TouchControlsEnabled
	if v176 then
		v176 = v_u_4.PreferredInput == Enum.PreferredInput.Touch
	end
	if v176 and not p175.touchGui then
		p175:CreateTouchGuiContainer()
	end
	if p175.touchGui then
		p175.touchGui.Enabled = v176 and true or false
	end
end
function v_u_1.SwitchToController(p177, p178) -- name: SwitchToController
	if p178 then
		if not p177.controllers[p178] then
			p177.controllers[p178] = p178.new(p177.data)
		end
		if p177.activeController ~= p177.controllers[p178] then
			if p177.activeController then
				p177.activeController:Enable(false)
			end
			p177.activeController = p177.controllers[p178]
			p177.activeControlModule = p178
			p177:UpdateActiveControlModuleEnabled()
		end
	else
		if p177.activeController then
			p177.activeController:Enable(false)
		end
		p177.activeController = nil
		p177.activeControlModule = nil
	end
end
function v_u_1.UpdateMovementMode(p179) -- name: UpdateMovementMode
	-- upvalues: (copy) v_u_4
	p179:UpdateTouchGuiVisibility()
	if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
		local v180, v181 = p179:SelectTouchModule()
		if v181 and p179.touchControlFrame then
			p179:SwitchToController(v180)
			return
		end
	else
		p179:SwitchToController((p179:SelectComputerMovementModule()))
	end
end
function v_u_1.CreateTouchGuiContainer(p182) -- name: CreateTouchGuiContainer
	-- upvalues: (copy) v_u_14, (copy) v_u_20
	if p182.playerGui then
		if p182.touchGui then
			p182.touchGui:Destroy()
		end
		p182.touchGui = Instance.new("ScreenGui")
		p182.touchGui.Name = "TouchGui"
		p182.touchGui.ResetOnSpawn = false
		p182.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		if v_u_14 and v_u_20 then
			p182.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
		end
		p182.touchGui.ClipToDeviceSafeArea = false
		p182.touchControlFrame = Instance.new("Frame")
		p182.touchControlFrame.Name = "TouchControlFrame"
		p182.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
		p182.touchControlFrame.BackgroundTransparency = 1
		p182.touchControlFrame.Parent = p182.touchGui
		p182.touchGui.Parent = p182.playerGui
	end
end
function v_u_1.GetClickToMoveController(p183) -- name: GetClickToMoveController
	-- upvalues: (copy) v_u_28
	if not p183.controllers[v_u_28] then
		p183.controllers[v_u_28] = v_u_28.new()
	end
	return p183.controllers[v_u_28]
end
function v_u_1.ProcessInputs(_, p184, _) -- name: ProcessInputs
	-- upvalues: (copy) v_u_14, (ref) v_u_32, (copy) v_u_16, (copy) v_u_24
	if v_u_14 then
		if not v_u_32.get(p184):isEnabled() then
			if v_u_16 then
				v_u_24.processPCSInputs(p184)
			else
				v_u_24.SendInputToHumanoidForServerAuth(p184)
			end
		end
	else
		if v_u_16 then
			v_u_24.processPCSInputs(p184)
			return
		end
		local v185 = p184.Character
		if v185 == nil then
			return
		end
		local v186 = v185:FindFirstChild("Humanoid")
		if v186 == nil then
			return
		end
		local v187 = p184:FindFirstChild("InputContexts")
		if v187 == nil then
			return
		end
		local v188 = v187:FindFirstChild("CharacterContext")
		if v188 == nil then
			return
		end
		local v189 = v188.MoveAction
		local v190 = v188.RotationAction
		local v191 = v188.JumpAction
		local v192
		if v189 == nil then
			v192 = Vector2.new(0, 0)
		else
			v192 = v189:GetState()
		end
		local v193 = p184:GetCameraState().CFrame.LookVector
		if v192.X == v192.X and (v192.Y == v192.Y and v192.X ~= (1 / 0)) and v192.Y ~= (1 / 0) and (v193.X == v193.X and (v193.Y == v193.Y and (v193.Z == v193.Z and (v193.X ~= (1 / 0) and v193.Y ~= (1 / 0)))) and v193.Z ~= (1 / 0) and v193.Magnitude > 0) then
			if v186:GetState() ~= Enum.HumanoidStateType.Swimming then
				local v194 = v193.X
				local v195 = v193.Z
				v193 = Vector3.new(v194, 0, v195).Unit
			end
			local v196 = v193:Cross(Vector3.new(0, 1, 0)).Unit
			v186:Move(v193 * v192.Y + v196 * v192.X)
			if v190:GetState() then
				v186.AutoRotate = false
				if v186.SeatPart == nil and (v186.RootPart ~= nil and not (v186.Sit or v186.RootPart:IsGrounded())) then
					v186.RootPart.CFrame = CFrame.new(v186.RootPart.CFrame.Position, v186.RootPart.CFrame.Position + v193)
				end
			else
				v186.AutoRotate = true
			end
		end
		local v197
		if v191 == nil then
			v197 = false
		else
			v197 = v191:GetState()
		end
		v186.Jump = v197
	end
end
if v_u_3:IsClient() then
	return v_u_1.new()
else
	return v_u_1
end