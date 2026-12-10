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
local v_u_14 = v12.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v12.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local v_u_15 = v12.getUserFlag("UserPlayerScriptsBindActivateOnIAS")
local v_u_16 = v12.getUserFlag("UserPlayerScriptsPlayerControlState2") or v12.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local v_u_17 = v12.getUserFlag("UserPlayerScriptsTaskDeferSimulation")
local v_u_18 = v12.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove")
local v_u_19 = v12.getUserFlag("UserPlayerScriptsSupportMicroGamepad")
local v_u_20 = v12.getUserFlag("UserAbilitiesUserInterfaceC")
local v_u_21 = v12.getUserFlag("UserPSUseBindToAnimation")
local v_u_22 = v12.getUserFlag("UserServerAuthorityDontSetAutoRotate")
local v_u_23 = v12.getUserFlag("UserControlModuleDisabledUpdate")
local v_u_24 = require(script:WaitForChild("ActionController"))
local v_u_25
if v_u_14 or v_u_16 then
	v_u_25 = require(script:WaitForChild("InputReplication"))
else
	v_u_25 = nil
end
local v_u_26
if v_u_14 then
	v_u_26 = require(script:WaitForChild("InputSlots"))
else
	v_u_26 = nil
end
local v_u_27
if v_u_3:IsClient() then
	v_u_27 = require(script:WaitForChild("DynamicThumbstick"))
else
	v_u_27 = nil
end
local v_u_28 = require(script:WaitForChild("ClassicThumbstick"))
local v_u_29 = require(script:WaitForChild("ClickToMoveController"))
local v_u_30 = require(script:WaitForChild("TouchJump"))
local v_u_31
if v_u_14 then
	v_u_31 = require(script:WaitForChild("TouchAbilities"))
else
	v_u_31 = nil
end
local v_u_32 = require(script:WaitForChild("VehicleController"))
local v_u_33, v_u_34
if v_u_14 then
	v_u_33 = require(script:WaitForChild("AvatarAbilitiesInterface"))
	v_u_34 = v_u_33.get(v_u_2.LocalPlayer)
else
	v_u_33 = nil
	v_u_34 = nil
end
local v_u_35 = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction")
local _ = Enum.ContextActionPriority.Medium.Value
local v_u_36 = v11.get("VRFirstPersonState")
local v_u_37 = {
	[Enum.TouchMovementMode.DPad] = v_u_27,
	[Enum.DevTouchMovementMode.DPad] = v_u_27,
	[Enum.TouchMovementMode.Thumbpad] = v_u_27,
	[Enum.DevTouchMovementMode.Thumbpad] = v_u_27,
	[Enum.TouchMovementMode.Thumbstick] = v_u_28,
	[Enum.DevTouchMovementMode.Thumbstick] = v_u_28,
	[Enum.TouchMovementMode.DynamicThumbstick] = v_u_27,
	[Enum.DevTouchMovementMode.DynamicThumbstick] = v_u_27,
	[Enum.TouchMovementMode.ClickToMove] = v_u_29,
	[Enum.DevTouchMovementMode.ClickToMove] = v_u_29,
	[Enum.TouchMovementMode.Default] = v_u_27,
	[Enum.ComputerMovementMode.Default] = v_u_24,
	[Enum.ComputerMovementMode.KeyboardMouse] = v_u_24,
	[Enum.DevComputerMovementMode.KeyboardMouse] = v_u_24,
	[Enum.DevComputerMovementMode.Scriptable] = nil,
	[Enum.ComputerMovementMode.ClickToMove] = v_u_29,
	[Enum.DevComputerMovementMode.ClickToMove] = v_u_29
}
function v_u_1.new() -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_32, (copy) v_u_8, (copy) v_u_14, (ref) v_u_34, (copy) v_u_5, (copy) v_u_4, (copy) v_u_15, (copy) v_u_10
	local v38 = v_u_1
	local v_u_39 = setmetatable({}, v38)
	if v_u_3:IsServer() then
		return v_u_39
	end
	v_u_39.controllers = {}
	v_u_39.activeControlModule = nil
	v_u_39.activeController = nil
	v_u_39.touchJumpController = nil
	v_u_39.touchAbilitiesController = nil
	v_u_39.moveFunction = v_u_2.LocalPlayer.Move
	v_u_39.humanoid = nil
	v_u_39.controlsEnabled = true
	v_u_39.enabled = false
	v_u_39.humanoidSeatedConn = nil
	v_u_39.vehicleController = nil
	v_u_39.touchControlFrame = nil
	v_u_39.currentTorsoAngle = 0
	v_u_39.inputMoveVector = Vector3.new(0, 0, 0)
	v_u_39.renderedRotationOverride = nil
	v_u_39.vehicleController = v_u_32.new()
	v_u_2.LocalPlayer.CharacterAdded:Connect(function(p40)
		-- upvalues: (copy) v_u_39
		v_u_39:OnCharacterAdded(p40)
	end)
	v_u_2.LocalPlayer.CharacterRemoving:Connect(function(p41)
		-- upvalues: (copy) v_u_39
		v_u_39:OnCharacterRemoving(p41)
	end)
	if v_u_2.LocalPlayer.Character then
		v_u_39:OnCharacterAdded(v_u_2.LocalPlayer.Character)
	end
	v_u_8:GetPropertyChangedSignal("TouchMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
	end)
	v_u_2.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
	end)
	v_u_8:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
	end)
	v_u_2.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
	end)
	if v_u_14 then
		v_u_34:GetEnabledChangedSignal():Connect(function()
			-- upvalues: (copy) v_u_39
			v_u_39:UpdateAbilitiesControllers()
		end)
	end
	v_u_39.playerGui = nil
	v_u_39.touchGui = nil
	v_u_39.playerGuiAddedConn = nil
	v_u_5:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
		v_u_39:UpdateActiveControlModuleEnabled()
	end)
	v_u_4:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		-- upvalues: (copy) v_u_39
		v_u_39:UpdateMovementMode()
	end)
	v_u_39.playerGui = v_u_2.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not v_u_39.playerGui then
		v_u_39.playerGuiAddedConn = v_u_2.LocalPlayer.ChildAdded:Connect(function(p42)
			-- upvalues: (copy) v_u_39
			if p42:IsA("PlayerGui") then
				v_u_39.playerGui = p42
				v_u_39.playerGuiAddedConn:Disconnect()
				v_u_39.playerGuiAddedConn = nil
				v_u_39:UpdateMovementMode()
			end
		end)
	end
	if v_u_15 then
		v_u_10:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
	end
	return v_u_39
end
local function v_u_49(p43) -- name: _fireCustomInputs
	-- upvalues: (copy) v_u_23, (copy) v_u_8
	local v44 = not v_u_23
	assert(v44)
	local v45 = p43:FindFirstChild("InputContexts")
	if v45 == nil then
		return
	else
		local v46 = v45:FindFirstChild("CharacterContext")
		if v46 ~= nil then
			local v47 = v46:FindFirstChild("RotationAction")
			local v48 = v47 and v47:FindFirstChild("RotationScriptableBinding")
			if v48 then
				v48:Fire(v_u_8.RotationType == Enum.RotationType.CameraRelative)
			end
		end
	end
end
function v_u_1.restoreSimulatedRotation(p50) -- name: restoreSimulatedRotation
	local v51 = p50.renderedRotationOverride
	if v51 ~= nil then
		if v51.rootPart.Parent ~= nil then
			v51.rootPart.CFrame = CFrame.new(v51.rootPart.CFrame.Position) * v51.simulatedRotation
		end
		p50.renderedRotationOverride = nil
	end
end
function v_u_1.applyRenderedRotation(p52) -- name: applyRenderedRotation
	-- upvalues: (copy) v_u_6
	local v53 = v_u_6.CurrentCamera
	local v54 = p52.humanoid
	local v55
	if v54 then
		v55 = v54.RootPart
	else
		v55 = v54
	end
	if v53 == nil or (v55 == nil or (v54.Sit or (v54.SeatPart ~= nil or (v55:IsGrounded() or v54:GetState() == Enum.HumanoidStateType.Swimming)))) then
		return
	else
		local v56 = v53.CFrame.LookVector
		local v57 = v56.X
		local v58 = v56.Z
		local v59 = Vector3.new(v57, 0, v58)
		if v59.Magnitude >= 0.001 then
			if p52.renderedRotationOverride ~= nil and p52.renderedRotationOverride.rootPart ~= v55 then
				p52:restoreSimulatedRotation()
			end
			if p52.renderedRotationOverride == nil then
				p52.renderedRotationOverride = {
					["rootPart"] = v55,
					["simulatedRotation"] = v55.CFrame.Rotation
				}
			end
			local v60 = v55.CFrame.Position
			v55.CFrame = CFrame.lookAt(v60, v60 + v59)
		end
	end
end
local function v_u_63(p61) -- name: _cloneInputs
	-- upvalues: (copy) v_u_7
	local v62 = v_u_7.PlayerModule.InputContexts:Clone()
	v62.CharacterContext.Enabled = true
	v62.CameraContext.Enabled = true
	v62.Parent = p61
end
function v_u_1.InitializeServerAuthority(p_u_64) -- name: InitializeServerAuthority
	-- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_2, (copy) v_u_25, (copy) v_u_7, (copy) v_u_63, (copy) v_u_16, (copy) v_u_17, (ref) v_u_33, (copy) v_u_21, (copy) v_u_22, (copy) v_u_23, (copy) v_u_49, (copy) v_u_8, (ref) v_u_34
	if v_u_3:IsServer() then
		if v_u_14 then
			for _, v65 in v_u_2:GetPlayers() do
				v_u_25.CloneInputsIfAbsent(v65)
			end
			v_u_2.PlayerAdded:Connect(v_u_25.CloneInputsIfAbsent)
		else
			for _, v66 in v_u_2:GetPlayers() do
				local v67 = v_u_7.PlayerModule.InputContexts:Clone()
				v67.CharacterContext.Enabled = true
				v67.CameraContext.Enabled = true
				v67.Parent = v66
			end
			v_u_2.PlayerAdded:Connect(v_u_63)
		end
		if v_u_16 then
			for _, v68 in v_u_2:GetPlayers() do
				v_u_25.createPlayerControlState(v68)
			end
			v_u_2.PlayerAdded:Connect(v_u_25.createPlayerControlState)
		end
		if v_u_14 and v_u_17 then
			for _, v69 in v_u_2:GetPlayers() do
				v_u_33.get(v69)
			end
			v_u_2.PlayerAdded:Connect(function(p70)
				-- upvalues: (ref) v_u_33
				v_u_33.get(p70)
			end)
		end
		if v_u_21 then
			v_u_3:BindToAnimation(function(p71)
				-- upvalues: (ref) v_u_2, (copy) p_u_64
				for _, v72 in v_u_2:GetPlayers() do
					p_u_64:ProcessInputs(v72, p71)
				end
			end, Enum.StepFrequency.Hz60)
		else
			v_u_3:BindToSimulation(function(p73)
				-- upvalues: (ref) v_u_2, (copy) p_u_64
				for _, v74 in v_u_2:GetPlayers() do
					p_u_64:ProcessInputs(v74, p73)
				end
			end, Enum.StepFrequency.Hz60)
		end
	else
		if v_u_16 then
			v_u_25.watchForPlayerControlState(v_u_2.LocalPlayer)
		end
		if v_u_22 then
			v_u_3.PreAnimation:Connect(function()
				-- upvalues: (copy) p_u_64
				p_u_64:restoreSimulatedRotation()
			end)
		end
		v_u_3:BindToRenderStep("CameraInput", Enum.RenderPriority.Last.Value, function()
			-- upvalues: (ref) v_u_23, (ref) v_u_16, (ref) v_u_25, (ref) v_u_2, (copy) p_u_64, (ref) v_u_14, (ref) v_u_49, (ref) v_u_22, (ref) v_u_8, (ref) v_u_34
			if not v_u_23 then
				if v_u_16 then
					v_u_25.writeInputToCS(v_u_2.LocalPlayer, p_u_64)
				elseif v_u_14 then
					v_u_25.FireCustomInputs(v_u_2.LocalPlayer)
				else
					v_u_49(v_u_2.LocalPlayer)
				end
			end
			if v_u_22 and (v_u_8.RotationType == Enum.RotationType.CameraRelative and not (v_u_14 and v_u_34:isEnabled())) then
				p_u_64:applyRenderedRotation()
			end
		end)
		if v_u_21 then
			v_u_3:BindToAnimation(function(p75)
				-- upvalues: (copy) p_u_64, (ref) v_u_2
				p_u_64:ProcessInputs(v_u_2.LocalPlayer, p75)
			end, Enum.StepFrequency.Hz60)
		else
			v_u_3:BindToSimulation(function(p76)
				-- upvalues: (copy) p_u_64, (ref) v_u_2
				p_u_64:ProcessInputs(v_u_2.LocalPlayer, p76)
			end, Enum.StepFrequency.Hz60)
		end
	end
	if p_u_64.data and p_u_64.data.eventBus then
		p_u_64.data.isServerAuthority = true
		p_u_64.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true)
	end
end
function v_u_1.GetEstimatedVRTorsoFrame(p77) -- name: GetEstimatedVRTorsoFrame
	-- upvalues: (copy) v_u_9
	local v78 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
	local _, v79, _ = v78:ToEulerAnglesYXZ()
	local v80 = -v79
	if v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and v_u_9:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
		local v81 = v_u_9:GetUserCFrame(Enum.UserCFrame.LeftHand)
		local v82 = v_u_9:GetUserCFrame(Enum.UserCFrame.RightHand)
		local v83 = v78.Position - v81.Position
		local v84 = v78.Position - v82.Position
		local v85 = v83.X
		local v86 = v83.Z
		local v87 = -math.atan2(v85, v86)
		local v88 = v84.X
		local v89 = v84.Z
		local v90 = (-math.atan2(v88, v89) - v87 + 12.566370614359172) % 6.283185307179586
		if v90 > 3.141592653589793 then
			v90 = v90 - 6.283185307179586
		end
		local v91 = (v87 + v90 / 2 + 12.566370614359172) % 6.283185307179586
		if v91 > 3.141592653589793 then
			v91 = v91 - 6.283185307179586
		end
		local v92 = (v80 - p77.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
		if v92 > 3.141592653589793 then
			v92 = v92 - 6.283185307179586
		end
		local v93 = (v91 - p77.currentTorsoAngle + 12.566370614359172) % 6.283185307179586
		if v93 > 3.141592653589793 then
			v93 = v93 - 6.283185307179586
		end
		local v94
		if v93 > -1.5707963267948966 then
			v94 = v93 < 1.5707963267948966
		else
			v94 = false
		end
		if not v94 then
			v93 = v92
		end
		local v95 = math.min(v93, v92)
		local v96 = math.max(v93, v92)
		local v97 = 0
		if v95 > 0 then
			v96 = v95
		elseif v96 >= 0 then
			v96 = v97
		end
		p77.currentTorsoAngle = v96 + p77.currentTorsoAngle
	else
		p77.currentTorsoAngle = v80
	end
	return CFrame.new(v78.Position) * CFrame.fromEulerAnglesYXZ(0, -p77.currentTorsoAngle, 0)
end
function v_u_1.GetActiveController(p98) -- name: GetActiveController
	return p98.activeController
end
function v_u_1.UpdateAbilitiesControllers(p99) -- name: UpdateAbilitiesControllers
	-- upvalues: (copy) v_u_4, (copy) v_u_29, (copy) v_u_28, (ref) v_u_27, (ref) v_u_34, (copy) v_u_30, (copy) v_u_31
	local v100 = p99.enabled and p99.touchControlFrame
	if v100 then
		if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
			v100 = (p99.activeControlModule == v_u_29 or p99.activeControlModule == v_u_28) and true or p99.activeControlModule == v_u_27
		else
			v100 = false
		end
	end
	local v101
	if v100 then
		v101 = not v_u_34:isEnabled()
	else
		v101 = v100
	end
	if v100 then
		v100 = v_u_34:isEnabled()
	end
	if v101 then
		if not p99.controllers[v_u_30] then
			p99.controllers[v_u_30] = v_u_30.new(p99.data)
		end
		p99.touchJumpController = p99.controllers[v_u_30]
		p99.touchJumpController:Enable(true, p99.touchControlFrame)
	elseif p99.touchJumpController then
		p99.touchJumpController:Enable(false)
	end
	if v100 then
		if not p99.controllers[v_u_31] then
			p99.controllers[v_u_31] = v_u_31.new(p99.touchControlFrame)
		end
		p99.touchAbilitiesController = p99.controllers[v_u_31]
		p99.touchAbilitiesController:Enable(true)
	elseif p99.touchAbilitiesController then
		p99.touchAbilitiesController:Enable(false)
	end
end
function v_u_1.UpdateActiveControlModuleEnabled(p_u_102) -- name: UpdateActiveControlModuleEnabled
	-- upvalues: (copy) v_u_14, (ref) v_u_34, (copy) v_u_2, (copy) v_u_4, (copy) v_u_29, (copy) v_u_28, (ref) v_u_27, (copy) v_u_30, (copy) v_u_5
	local function v103()
		-- upvalues: (ref) v_u_14, (copy) p_u_102, (ref) v_u_34, (ref) v_u_2
		if v_u_14 then
			p_u_102.enabled = false
		end
		p_u_102.activeController:Enable(false)
		if v_u_14 then
			p_u_102:UpdateAbilitiesControllers()
		elseif p_u_102.touchJumpController then
			p_u_102.touchJumpController:Enable(false)
		end
		if p_u_102.moveFunction and not (v_u_14 and v_u_34:isEnabled()) then
			p_u_102.moveFunction(v_u_2.LocalPlayer, Vector3.new(0, 0, 0), true)
		end
	end
	local function v104()
		-- upvalues: (ref) v_u_14, (copy) p_u_102, (ref) v_u_4, (ref) v_u_29, (ref) v_u_28, (ref) v_u_27, (ref) v_u_30, (ref) v_u_2
		if v_u_14 then
			p_u_102.enabled = true
			p_u_102:UpdateAbilitiesControllers()
		elseif p_u_102.touchControlFrame and (v_u_4.PreferredInput == Enum.PreferredInput.Touch and (p_u_102.activeControlModule == v_u_29 or (p_u_102.activeControlModule == v_u_28 or p_u_102.activeControlModule == v_u_27))) then
			if not p_u_102.controllers[v_u_30] then
				p_u_102.controllers[v_u_30] = v_u_30.new(p_u_102.data)
			end
			p_u_102.touchJumpController = p_u_102.controllers[v_u_30]
			p_u_102.touchJumpController:Enable(true, p_u_102.touchControlFrame)
		elseif p_u_102.touchJumpController then
			p_u_102.touchJumpController:Enable(false)
		end
		if p_u_102.activeControlModule == v_u_29 then
			p_u_102.activeController:Enable(true, v_u_2.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, p_u_102.touchJumpController)
			return
		elseif p_u_102.touchControlFrame then
			p_u_102.activeController:Enable(true, p_u_102.touchControlFrame)
		else
			p_u_102.activeController:Enable(true)
		end
	end
	if p_u_102.activeController then
		if p_u_102.controlsEnabled then
			if v_u_5.TouchControlsEnabled or (v_u_4.PreferredInput ~= Enum.PreferredInput.Touch or p_u_102.activeControlModule ~= v_u_29 and (p_u_102.activeControlModule ~= v_u_28 and p_u_102.activeControlModule ~= v_u_27)) then
				v104()
			else
				v103()
			end
		else
			v103()
			return
		end
	else
		return
	end
end
function v_u_1.Enable(p105, p106) -- name: Enable
	-- upvalues: (copy) v_u_23
	if v_u_23 then
		warn("ControlModule:Enable() and ControlModule:Disable() are deprecated and will be removed soon; set require(\"@rbx/PlayerModule\").ControlModule.Enabled instead")
		return
	else
		local v107 = p106 == nil and true or p106
		if p105.controlsEnabled == v107 then
			return
		else
			p105.controlsEnabled = v107
			if p105.activeController then
				p105:UpdateActiveControlModuleEnabled()
			end
		end
	end
end
function v_u_1.Disable(p108) -- name: Disable
	p108:Enable(false)
end
function v_u_1.SelectComputerMovementModule(_) -- name: SelectComputerMovementModule
	-- upvalues: (copy) v_u_19, (copy) v_u_4, (copy) v_u_24, (copy) v_u_2, (copy) v_u_8, (copy) v_u_29, (copy) v_u_37
	local v_u_109 = false
	if v_u_19 then
		local function v110()
			-- upvalues: (ref) v_u_109, (ref) v_u_4
			v_u_109 = v_u_4.PreferredInput == Enum.PreferredInput.MicroGamepad
		end
		pcall(v110)
	end
	if v_u_4.PreferredInput == Enum.PreferredInput.KeyboardAndMouse or (v_u_4.PreferredInput == Enum.PreferredInput.Gamepad or v_u_109) then
		local v111 = v_u_24
		local v112 = v_u_2.LocalPlayer.DevComputerMovementMode
		if v112 == Enum.DevComputerMovementMode.UserChoice then
			if v_u_8.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
				v111 = v_u_29
			end
		else
			v111 = v_u_37[v112]
			if not v111 and v112 ~= Enum.DevComputerMovementMode.Scriptable then
				warn("No character control module is associated with DevComputerMovementMode ", v112)
			end
		end
		if v111 then
			return v111, true
		elseif v112 == Enum.DevComputerMovementMode.Scriptable then
			return nil, true
		else
			return nil, false
		end
	else
		return nil, false
	end
end
function v_u_1.SelectTouchModule(_) -- name: SelectTouchModule
	-- upvalues: (copy) v_u_2, (copy) v_u_37, (copy) v_u_8
	local v113 = v_u_2.LocalPlayer.DevTouchMovementMode
	local v114
	if v113 == Enum.DevTouchMovementMode.UserChoice then
		v114 = v_u_37[v_u_8.TouchMovementMode]
	else
		if v113 == Enum.DevTouchMovementMode.Scriptable then
			return nil, true
		end
		v114 = v_u_37[v113]
	end
	return v114, true
end
function v_u_1.calculateRawMoveVector(p115, p116, p117) -- name: calculateRawMoveVector
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_35
	local v118 = v_u_6.CurrentCamera
	if not v118 then
		return p117
	end
	local v119 = v118.CFrame
	if v_u_9.VREnabled and p116.RootPart then
		local v120 = p115:GetEstimatedVRTorsoFrame()
		if (v118.Focus.Position - v119.Position).Magnitude < 3 then
			v119 = v119 * v120
		else
			v119 = v118.CFrame * (v120.Rotation + v120.Position * v118.HeadScale)
		end
	end
	if p116:GetState() ~= Enum.HumanoidStateType.Swimming then
		local _, _, _, v125, v122, v123, _, _, v124, _, _, v125 = v119:GetComponents()
		if v124 >= 1 or v124 <= -1 then
			v123 = -v122 * math.sign(v124)
		end
		local v126 = v125 * v125 + v123 * v123
		local v127 = math.sqrt(v126)
		local v128 = (v125 * p117.X + v123 * p117.Z) / v127
		local v129 = (v125 * p117.Z - v123 * p117.X) / v127
		return Vector3.new(v128, 0, v129)
	end
	if not v_u_9.VREnabled then
		return v119:VectorToWorldSpace(p117)
	end
	local v130 = p117.X
	local v131 = p117.Z
	local v132 = Vector3.new(v130, 0, v131)
	if v132.Magnitude < 0.01 then
		return Vector3.new(0, 0, 0)
	end
	local v133 = not (v_u_35 and v_u_35.Enabled) and 0 or -v_u_35:GetState().Y / 2.31
	local v134 = -v132.X
	local v135 = -v132.Z
	local v136 = math.atan2(v134, v135)
	local _, v137, _ = v119:ToEulerAnglesYXZ()
	local v138 = v136 + v137
	return CFrame.fromEulerAnglesYXZ(v133, v138, 0).LookVector
end
function v_u_1.initialize(p139, p140) -- name: initialize
	-- upvalues: (copy) v_u_24, (copy) v_u_14, (copy) v_u_26
	p139.data = p140
	p139:UpdateMovementMode()
	v_u_24.initializeActions(p139.data)
	if v_u_14 then
		v_u_26.setupSlotActions(p139.data.player, p139.data.isServerAuthority)
	end
end
function v_u_1.Update(p141, p142, p143) -- name: Update
	-- upvalues: (copy) v_u_23, (copy) v_u_24, (copy) v_u_9
	local v144 = p142.player
	assert(v144)
	local v145 = p142.character
	assert(v145)
	if v_u_23 or p141.humanoid then
		local v146 = p142.controlModule
		local v147 = p142.playerModule.ControlModule.Enabled
		if v_u_23 then
			v146.enabled = v147
			if v147 == p141.controlsEnabled then
				if not v147 then
					return
				end
			else
				p141.controlsEnabled = v147
				p141:UpdateActiveControlModuleEnabled()
			end
		end
		if v147 then
			if v_u_23 and not p141.humanoid then
				return
			else
				v_u_24.initializeActions(p142)
				if not v_u_23 or v146.actions.MoveAction and v146.actions.JumpAction then
					if p141.activeController and (p141.activeController.enabled and p141.humanoid) then
						v_u_24.update(p142)
						p141:GetClickToMoveController():Update(p142, p143)
						local v148 = v146.moveVector.X
						local v149 = -v146.moveVector.Y
						local v150 = Vector3.new(v148, 0, v149)
						if p141.vehicleController then
							local v151
							v150, v151 = p141.vehicleController:Update(v150, true)
							_ = v151
						end
						local v152 = p141:calculateRawMoveVector(p141.humanoid, v150)
						p141.inputMoveVector = v152
						if v_u_9.VREnabled then
							v152 = p141:updateVRMoveVector(v152)
						end
						v146.worldMoveVector = v152
						p141:characterMove(p142)
					end
				end
			end
		else
			v146.isJumping = false
			v146.moveVector = Vector2.new()
			v146.worldMoveVector = Vector3.new()
			v_u_24.update(p142)
			p141.inputMoveVector = Vector3.new()
			if p141.vehicleController then
				p141.vehicleController:Update(Vector3.new(), true)
			end
			p141:characterMove(p142)
			return
		end
	else
		return
	end
end
function v_u_1.characterMove(p153, p154) -- name: characterMove
	-- upvalues: (copy) v_u_23, (copy) v_u_16, (copy) v_u_14, (ref) v_u_34, (copy) v_u_25, (copy) v_u_2, (copy) v_u_18
	if not v_u_23 or p153.humanoid then
		local v155 = p154.controlModule
		if v_u_16 then
			if not p154.isServerAuthority then
				if not (v_u_14 and v_u_34:isEnabled()) then
					p153.moveFunction(v_u_2.LocalPlayer, v155.worldMoveVector, false)
					p153.humanoid.Jump = v155.isJumping
					return
				end
				if not v_u_23 then
					v_u_25.writeInputToCS(v_u_2.LocalPlayer, p153)
					return
				end
			end
		elseif not (v_u_18 and p154.isServerAuthority or v_u_14 and v_u_34:isEnabled()) then
			p153.moveFunction(v_u_2.LocalPlayer, v155.worldMoveVector, false)
			p153.humanoid.Jump = v155.isJumping
		end
	end
end
function v_u_1.updateVRMoveVector(p156, p157) -- name: updateVRMoveVector
	-- upvalues: (copy) v_u_13, (copy) v_u_36, (copy) v_u_9
	local v158 = workspace.CurrentCamera
	local v159 = v158.Focus.Position - v158.CFrame.Position
	local v160
	if v_u_13 then
		v160 = v_u_36.inFirstPerson
	else
		v160 = v159.Magnitude < 5
	end
	if p157.Magnitude ~= 0 or (not v160 or (not v_u_9.AvatarGestures or (not p156.humanoid or p156.humanoid.Sit))) then
		return p157
	end
	local v161 = v_u_9:GetUserCFrame(Enum.UserCFrame.Head)
	local v162 = v161.Rotation + v161.Position * v158.HeadScale
	local v163 = -0.7 * p156.humanoid.RootPart.Size.Y / 2
	local v164 = (v158.CFrame * v162 * CFrame.new(0, v163, 0)).Position - p156.humanoid.RootPart.CFrame.Position
	local v165 = v164.x
	local v166 = v164.z
	local v167 = Vector3.new(v165, 0, v166)
	if v_u_13 then
		local v168 = (v158.Focus.Position - v158.CFrame.Position).Magnitude
		local v169 = 4 * v158.HeadScale
		if math.max(v169, 1) < v168 then
			return p157
		end
	end
	return v167
end
function v_u_1.OnHumanoidSeated(p170, p171, p172) -- name: OnHumanoidSeated
	if p171 then
		if p172 and p172:IsA("VehicleSeat") then
			if not p170.vehicleController then
				p170.vehicleController = p170.vehicleController.new()
			end
			p170.vehicleController:Enable(true, p172)
			return
		end
	elseif p170.vehicleController then
		p170.vehicleController:Enable(false, p172)
	end
end
function v_u_1.OnCharacterAdded(p_u_173, p174) -- name: OnCharacterAdded
	p_u_173.humanoid = p174:FindFirstChildOfClass("Humanoid")
	while not p_u_173.humanoid do
		p174.ChildAdded:wait()
		p_u_173.humanoid = p174:FindFirstChildOfClass("Humanoid")
	end
	if p_u_173.humanoidSeatedConn then
		p_u_173.humanoidSeatedConn:Disconnect()
		p_u_173.humanoidSeatedConn = nil
	end
	p_u_173.humanoidSeatedConn = p_u_173.humanoid.Seated:Connect(function(p175, p176)
		-- upvalues: (copy) p_u_173
		p_u_173:OnHumanoidSeated(p175, p176)
	end)
	p_u_173:UpdateMovementMode()
end
function v_u_1.OnCharacterRemoving(p177, _) -- name: OnCharacterRemoving
	p177.humanoid = nil
	p177:UpdateMovementMode()
end
function v_u_1.UpdateTouchGuiVisibility(p178) -- name: UpdateTouchGuiVisibility
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v179 = p178.humanoid and v_u_5.TouchControlsEnabled
	if v179 then
		v179 = v_u_4.PreferredInput == Enum.PreferredInput.Touch
	end
	if v179 and not p178.touchGui then
		p178:CreateTouchGuiContainer()
	end
	if p178.touchGui then
		p178.touchGui.Enabled = v179 and true or false
	end
end
function v_u_1.SwitchToController(p180, p181) -- name: SwitchToController
	if p181 then
		if not p180.controllers[p181] then
			p180.controllers[p181] = p181.new(p180.data)
		end
		if p180.activeController ~= p180.controllers[p181] then
			if p180.activeController then
				p180.activeController:Enable(false)
			end
			p180.activeController = p180.controllers[p181]
			p180.activeControlModule = p181
			p180:UpdateActiveControlModuleEnabled()
		end
	else
		if p180.activeController then
			p180.activeController:Enable(false)
		end
		p180.activeController = nil
		p180.activeControlModule = nil
	end
end
function v_u_1.UpdateMovementMode(p182) -- name: UpdateMovementMode
	-- upvalues: (copy) v_u_4
	p182:UpdateTouchGuiVisibility()
	if v_u_4.PreferredInput == Enum.PreferredInput.Touch then
		local v183, v184 = p182:SelectTouchModule()
		if v184 and p182.touchControlFrame then
			p182:SwitchToController(v183)
			return
		end
	else
		p182:SwitchToController((p182:SelectComputerMovementModule()))
	end
end
function v_u_1.CreateTouchGuiContainer(p185) -- name: CreateTouchGuiContainer
	-- upvalues: (copy) v_u_14, (copy) v_u_20
	if p185.playerGui then
		if p185.touchGui then
			p185.touchGui:Destroy()
		end
		p185.touchGui = Instance.new("ScreenGui")
		p185.touchGui.Name = "TouchGui"
		p185.touchGui.ResetOnSpawn = false
		p185.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		if v_u_14 and v_u_20 then
			p185.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
		end
		p185.touchGui.ClipToDeviceSafeArea = false
		p185.touchControlFrame = Instance.new("Frame")
		p185.touchControlFrame.Name = "TouchControlFrame"
		p185.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
		p185.touchControlFrame.BackgroundTransparency = 1
		p185.touchControlFrame.Parent = p185.touchGui
		p185.touchGui.Parent = p185.playerGui
	end
end
function v_u_1.GetClickToMoveController(p186) -- name: GetClickToMoveController
	-- upvalues: (copy) v_u_29
	if not p186.controllers[v_u_29] then
		p186.controllers[v_u_29] = v_u_29.new()
	end
	return p186.controllers[v_u_29]
end
function v_u_1.ProcessInputs(_, p187, _) -- name: ProcessInputs
	-- upvalues: (copy) v_u_14, (ref) v_u_33, (copy) v_u_16, (copy) v_u_25
	if v_u_14 then
		if not v_u_33.get(p187):isEnabled() then
			if v_u_16 then
				v_u_25.processPCSInputs(p187)
			else
				v_u_25.SendInputToHumanoidForServerAuth(p187)
			end
		end
	else
		if v_u_16 then
			v_u_25.processPCSInputs(p187)
			return
		end
		local v188 = p187.Character
		if v188 == nil then
			return
		end
		local v189 = v188:FindFirstChild("Humanoid")
		if v189 == nil then
			return
		end
		local v190 = p187:FindFirstChild("InputContexts")
		if v190 == nil then
			return
		end
		local v191 = v190:FindFirstChild("CharacterContext")
		if v191 == nil then
			return
		end
		local v192 = v191.MoveAction
		local v193 = v191.RotationAction
		local v194 = v191.JumpAction
		local v195
		if v192 == nil then
			v195 = Vector2.new(0, 0)
		else
			v195 = v192:GetState()
		end
		local v196 = p187:GetCameraState().CFrame.LookVector
		if v195.X == v195.X and (v195.Y == v195.Y and v195.X ~= (1 / 0)) and v195.Y ~= (1 / 0) and (v196.X == v196.X and (v196.Y == v196.Y and (v196.Z == v196.Z and (v196.X ~= (1 / 0) and v196.Y ~= (1 / 0)))) and v196.Z ~= (1 / 0) and v196.Magnitude > 0) then
			if v189:GetState() ~= Enum.HumanoidStateType.Swimming then
				local v197 = v196.X
				local v198 = v196.Z
				v196 = Vector3.new(v197, 0, v198).Unit
			end
			local v199 = v196:Cross(Vector3.new(0, 1, 0)).Unit
			v189:Move(v196 * v195.Y + v199 * v195.X)
			if v193:GetState() then
				v189.AutoRotate = false
				if v189.SeatPart == nil and (v189.RootPart ~= nil and not (v189.Sit or v189.RootPart:IsGrounded())) then
					v189.RootPart.CFrame = CFrame.new(v189.RootPart.CFrame.Position, v189.RootPart.CFrame.Position + v196)
				end
			else
				v189.AutoRotate = true
			end
		end
		local v200
		if v194 == nil then
			v200 = false
		else
			v200 = v194:GetState()
		end
		v189.Jump = v200
	end
end
if v_u_3:IsClient() then
	return v_u_1.new()
else
	return v_u_1
end