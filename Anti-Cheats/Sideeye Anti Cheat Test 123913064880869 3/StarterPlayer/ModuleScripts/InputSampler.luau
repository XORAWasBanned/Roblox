-- Path: StarterPlayer.PlayerModule.InputSampler
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("Workspace")
local v_u_3 = UserSettings():GetService("UserGameSettings")
local v4 = require(script.Parent:WaitForChild("CommonUtils"))
require(script.Parent.Types)
local v5 = v4.get("FlagUtil")
local v6 = v5.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v5.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local v_u_7 = v5.getUserFlag("UserPlayerScriptsPlayerControlState2") or v5.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
local v_u_8 = v5.getUserFlag("UserAbilitiesUserInterfaceB")
local v_u_9 = v5.getUserFlag("UserControlModuleDisabledUpdate")
local v10 = require(script.Parent:WaitForChild("ControlModule"):WaitForChild("AvatarAbilitiesInterface"))
local v_u_11
if v6 then
	v_u_11 = v10.get(v1.LocalPlayer)
else
	v_u_11 = nil
end
local v_u_12 = v_u_8 and "ControlState" or "PlayerControlState"
local v_u_13 = {}
v_u_13.__index = v_u_13
function v_u_13.new() -- name: new
	-- upvalues: (copy) v_u_13
	local v14 = v_u_13
	return setmetatable({
		["controlData"] = {
			["enabled"] = true,
			["isJumping"] = false,
			["worldMoveVector"] = Vector3.new(0, 0, 0)
		}
	}, v14)
end
function v_u_13.Update(p15, p16) -- name: Update
	-- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_8, (copy) v_u_12, (copy) v_u_3, (copy) v_u_2, (copy) v_u_11
	if v_u_9 then
		local v17 = p16.player
		if v17 then
			if v_u_7 then
				local v18 = v17.Character
				if v18 then
					local v19
					if v_u_8 then
						v19 = v18:FindFirstChildOfClass(v_u_12)
					else
						v19 = v18:FindFirstChild(v_u_12)
					end
					if v19 then
						if v18:FindFirstChildOfClass("Humanoid") then
							local v20 = v_u_3.RotationType == Enum.RotationType.CameraRelative
							local v21 = v_u_2.CurrentCamera and v_u_2.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
							local v22 = v21.X
							local v23 = v21.Z
							local v24 = Vector3.new(v22, 0, v23)
							local v25 = {
								["RotateToLookDirection"] = v20,
								["LookDirection"] = v24.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v24.Unit
							}
							if p16.controlModule.enabled or p15.controlData.enabled then
								v25.Move = p16.controlModule.worldMoveVector
								if not (v_u_11 and v_u_11:isEnabled()) then
									v25.Jump = p16.controlModule.isJumping
								end
							end
							p15.controlData.enabled = p16.controlModule.enabled
							p15.controlData.isJumping = p16.controlModule.isJumping
							p15.controlData.worldMoveVector = p16.controlModule.worldMoveVector
							v19:UpdateFields(v25)
						end
					else
						return
					end
				else
					return
				end
			else
				if p16.isServerAuthority then
					local v26 = v17:FindFirstChild("InputContexts")
					if not v26 then
						return
					end
					local v27 = v26:FindFirstChild("CharacterContext")
					if not v27 then
						return
					end
					local v28 = v27:FindFirstChild("RotationAction")
					local v29 = v28 and v28:FindFirstChild("RotationScriptableBinding")
					if v29 then
						v29:Fire(v_u_3.RotationType == Enum.RotationType.CameraRelative)
					end
				end
				return
			end
		else
			return
		end
	else
		return
	end
end
return v_u_13.new()