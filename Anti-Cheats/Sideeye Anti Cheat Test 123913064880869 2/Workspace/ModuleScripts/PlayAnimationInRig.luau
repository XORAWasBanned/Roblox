-- Path: Workspace.TimePlayedLeaderboard.First Place Avatar.PlayAnimationInRig
local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ServerStorage")
if not (script.Parent and script.Parent.Parent) then
	return {}
end
local v3 = script.Parent.Parent:FindFirstChild("Settings")
local v_u_4 = require(v3).DO_DEBUG
if typeof(v_u_4) ~= "boolean" then
	v_u_4 = false
end
local v_u_5 = {
	["warn"] = function(...) -- name: warn
		-- upvalues: (copy) v_u_4
		if v_u_4 then
			warn("TopTimePlayed Board:", ...)
		end
	end,
	["log"] = function(...) -- name: log
		-- upvalues: (copy) v_u_4
		if v_u_4 then
			print("TopTimePlayed Board:", ...)
		end
	end
}
local v_u_6 = {}
local function v_u_11(p_u_7) -- name: getUsernameAsync
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_5
	if v_u_6[p_u_7] then
		return v_u_6[p_u_7]
	else
		local function v8()
			-- upvalues: (ref) v_u_1, (copy) p_u_7
			return v_u_1:GetNameFromUserIdAsync(p_u_7)
		end
		local v9, v10 = pcall(v8)
		if v9 then
			v_u_6[p_u_7] = v10
			return v10
		else
			v_u_5.warn(("Error retrieving username of userid %d. Cause: %s"):format(p_u_7, v10))
			return "Name not found"
		end
	end
end
local v_u_12 = {
	["currentId"] = -1,
	["animation"] = script.Parent:FindFirstChild("AnimationToPlay"),
	["tag"] = script.Parent:FindFirstChild("FirstPlaceTag"),
	["pedestal"] = script.Parent:FindFirstChild("Pedestal"),
	["rig"] = script.Parent:FindFirstChild("Rig")
}
v_u_12.rigCopy = v_u_12.rig:Clone()
v_u_12.rigCopyStorage = v2:FindFirstChild("TopTimePlayedLeaderboard_DancingRigStorage")
if not v_u_12.rigCopyStorage then
	v_u_12.rigCopyStorage = Instance.new("Folder")
	v_u_12.rigCopyStorage.Name = "TopTimePlayedLeaderboard_DancingRigStorage"
	v_u_12.rigCopyStorage.Parent = v2
end
v_u_12.rigCopy.Parent = v_u_12.rigCopyStorage
v_u_12.animationTrack = nil
function v_u_12.StopAnimationTrack() -- name: StopAnimationTrack
	-- upvalues: (copy) v_u_12
	if v_u_12.animationTrack then
		v_u_12.animationTrack:Stop()
		v_u_12.animationTrack = nil
	end
end
function v_u_12.AnimateRig() -- name: AnimateRig
	-- upvalues: (copy) v_u_12
	v_u_12.StopAnimationTrack()
	v_u_12.humanoid = v_u_12.rig.Humanoid
	v_u_12.rigAnimator = v_u_12.humanoid.Animator
	v_u_12.animationTrack = v_u_12.rigAnimator:LoadAnimation(v_u_12.animation)
	if v_u_12.animationTrack then
		v_u_12.animationTrack.Looped = true
		v_u_12.animationTrack:Play()
	end
end
function v_u_12.SetRigHumanoidDescription(p_u_13, p_u_14) -- name: SetRigHumanoidDescription
	-- upvalues: (copy) v_u_12, (copy) v_u_5, (copy) v_u_1, (copy) v_u_11
	if v_u_12.currentId == p_u_13 then
		v_u_5.log("First place player did not change since last check. Will skip loading the avatar")
	else
		v_u_12.currentId = p_u_13
		v_u_12.StopAnimationTrack()
		v_u_12.rig:Destroy()
		v_u_12.rig = v_u_12.rigCopy:Clone()
		v_u_12.rig.Parent = script.Parent
		v_u_12.AnimateRig()
		task.spawn(function()
			-- upvalues: (ref) v_u_1, (copy) p_u_13, (ref) v_u_12, (ref) v_u_11, (ref) v_u_5, (copy) p_u_14
			local v15 = 0
			local v_u_16 = nil
			local v17 = false
			v15 = v15 + 1
			local function v19()
				-- upvalues: (ref) v_u_1, (ref) p_u_13, (ref) v_u_12, (ref) v_u_16, (ref) v_u_11
				local v18 = v_u_1:GetHumanoidDescriptionFromUserId(p_u_13)
				v_u_12.humanoid:ApplyDescriptionResetAsync(v18)
				v_u_16 = v_u_11(p_u_13)
			end
			local v20, v21 = pcall(v19)
			if v20 then
				v17 = true
				local v22 = v_u_12.tag:Clone()
				v22.Enabled = true
				v22.Parent = v_u_12.rig.Head
				v_u_12.humanoid.DisplayName = v_u_16
				if p_u_14 then
					v_u_12.FitCharacterToPedestal()
				end
			else
				v_u_5.warn(("Failed to get humanoid description/username of userid %d. Cause: %s"):format(p_u_13, v21))
				task.wait(5)
			end
			if v15 < 3 and v17 ~= true then
				continue
			end
		end)
	end
end
function v_u_12.FitCharacterToPedestal() -- name: FitCharacterToPedestal
	-- upvalues: (copy) v_u_12
	if v_u_12.rig.PrimaryPart then
		(function(p23) -- name: setPivotToFoot
			local v24 = p23:FindFirstChild("LeftFoot")
			local v25 = p23:FindFirstChild("Left Leg")
			local v26 = nil
			if v24 then
				v26 = v24:FindFirstChild("LeftFootAttachment")
			elseif v25 then
				v26 = v25:FindFirstChild("LeftFootAttachment")
			end
			if v26 then
				local v27 = p23:GetPivot()
				local v28 = v27.Position.X
				local v29 = v26.WorldPosition.Y
				local v30 = v27.Position.Z
				local v31 = Vector3.new(v28, v29, v30)
				local v32 = CFrame.new(v31) * v27.Rotation
				p23.PrimaryPart.PivotOffset = p23.PrimaryPart.CFrame:ToObjectSpace(v32)
			end
		end)(v_u_12.rig)
		v_u_12.rig:PivotTo(v_u_12.pedestal:GetPivot())
	end
end
return v_u_12