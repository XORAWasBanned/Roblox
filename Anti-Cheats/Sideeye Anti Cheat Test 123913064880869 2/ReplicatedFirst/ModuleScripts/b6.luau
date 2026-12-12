-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.b6
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Workspace")
local v_u_4 = game:GetService("ContextActionService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = require(script.Parent.Parent.Shared.u5)
local v7 = {}
local v_u_8 = v_u_6.CODES.MOVER
local v_u_9 = {
	"WalkSpeed",
	"JumpPower",
	"JumpHeight",
	"HipHeight"
}
local v_u_10 = {
	Enum.HumanoidStateType.Running,
	Enum.HumanoidStateType.Freefall,
	Enum.HumanoidStateType.Landed,
	Enum.HumanoidStateType.Jumping
}
local v_u_11 = {
	[Enum.HumanoidStateType.Running] = true,
	[Enum.HumanoidStateType.RunningNoPhysics] = true
}
local v_u_12 = {
	[Enum.HumanoidStateType.Climbing] = true,
	[Enum.HumanoidStateType.Swimming] = true,
	[Enum.HumanoidStateType.Seated] = true,
	[Enum.HumanoidStateType.Physics] = true,
	[Enum.HumanoidStateType.Ragdoll] = true,
	[Enum.HumanoidStateType.FallingDown] = true,
	[Enum.HumanoidStateType.GettingUp] = true,
	[Enum.HumanoidStateType.Dead] = true
}
local v_u_13 = {
	["BodyVelocity"] = true,
	["BodyGyro"] = true,
	["BodyPosition"] = true,
	["BodyAngularVelocity"] = true,
	["BodyThrust"] = true,
	["LinearVelocity"] = true,
	["AngularVelocity"] = true,
	["AlignPosition"] = true,
	["AlignOrientation"] = true,
	["VectorForce"] = true
}
local function v_u_19(p14) -- name: isValidVec3
	local v15
	if typeof(p14) == "Vector3" and (p14.X == p14.X and (p14.Y == p14.Y and p14.Z == p14.Z)) then
		local v16 = p14.X
		if math.abs(v16) < 10000000 then
			local v17 = p14.Y
			if math.abs(v17) < 10000000 then
				local v18 = p14.Z
				v15 = math.abs(v18) < 10000000
			else
				v15 = false
			end
		else
			v15 = false
		end
	else
		v15 = false
	end
	return v15
end
local function v_u_39(p_u_20, p_u_21) -- name: isClientInWater
	-- upvalues: (copy) v_u_19, (copy) v_u_3
	local v22 = p_u_21.Position
	if not v_u_19(v22) then
		return false
	end
	local v23 = v22 - Vector3.new(4, 6, 4)
	local v24 = v22 + Vector3.new(4, 4, 4)
	local v_u_25 = Region3.new(v23, v24):ExpandToGrid(4)
	local function v26()
		-- upvalues: (ref) v_u_3, (copy) v_u_25
		return v_u_3.Terrain:ReadVoxels(v_u_25, 4)
	end
	local v27, v28 = pcall(v26)
	if v27 and v28 then
		local v29 = v28.Size
		for v30 = 1, v29.X do
			for v31 = 1, v29.Y do
				for v32 = 1, v29.Z do
					if v28[v30][v31][v32] ~= Enum.Material.Water then
						continue
					end
					return true
				end
			end
		end
	end
	local function v36()
		-- upvalues: (copy) p_u_20, (ref) v_u_3, (copy) p_u_21
		local v33 = OverlapParams.new()
		v33.FilterType = Enum.RaycastFilterType.Exclude
		v33.FilterDescendantsInstances = { p_u_20 }
		local v34 = v_u_3:GetPartBoundsInBox(p_u_21.CFrame, p_u_21.Size + Vector3.new(4, 6, 4), v33)
		for _, v35 in ipairs(v34) do
			if v35.Material ~= Enum.Material.Water and not string.find(string.lower(v35.Name), "water", 1, true) then
				continue
			end
			return true
		end
		return false
	end
	local v37, v38 = pcall(v36)
	return v37 and v38 and v38 or false
end
local function v_u_176(p_u_40, p_u_41, p_u_42) -- name: watchCharacter
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_3, (copy) v_u_13, (copy) v_u_11, (copy) v_u_2, (copy) v_u_19, (copy) v_u_12, (copy) v_u_39, (copy) v_u_1
	local v_u_43 = p_u_42:WaitForChild("Humanoid", 10)
	local v_u_44 = p_u_42:WaitForChild("HumanoidRootPart", 10)
	if v_u_43 and v_u_44 then
		local v_u_45 = {}
		if p_u_41.CheckProperties ~= false then
			for _, v_u_46 in ipairs(v_u_9) do
				local v47 = v_u_43:GetPropertyChangedSignal(v_u_46)
				local function v59()
					-- upvalues: (copy) v_u_46, (copy) v_u_43, (copy) p_u_40, (ref) v_u_8
					local v48 = v_u_46
					local v49 = v_u_43[v_u_46]
					local v50 = p_u_40
					local v51 = v_u_8
					local v52 = 3
					local v53 = "\n"
					local v54
					if type(v49) == "boolean" then
						v54 = v49 and "1" or "0"
					else
						v54 = (type(v49) ~= "number" or (v49 ~= v49 or math.abs(v49) == (1 / 0))) and "0.00" or ("%.2f"):format(v49)
					end
					local v55 = v48 .. v53 .. v54
					local v56 = "PR:%s:%s:%d"
					local v57
					if type(v49) == "boolean" then
						v57 = v49 and "1" or "0"
					else
						v57 = (type(v49) ~= "number" or (v49 ~= v49 or math.abs(v49) == (1 / 0))) and "0.00" or ("%.2f"):format(v49)
					end
					local v58 = os.clock() / 5
					v50(v51, v52, v55, v56:format(v48, v57, (math.floor(v58))))
				end
				v_u_45[#v_u_45 + 1] = v47:Connect(v59)
			end
			local v60 = v_u_43:GetPropertyChangedSignal("PlatformStand")
			local function v64()
				-- upvalues: (copy) v_u_43, (copy) p_u_40, (ref) v_u_8
				if v_u_43.PlatformStand then
					local v61 = p_u_40
					local v62 = v_u_8
					local v63 = os.clock() / 5
					v61(v62, 3, "PlatformStand\n1", ("PR:%s:%s:%d"):format("PlatformStand", "1", (math.floor(v63))))
				end
			end
			v_u_45[#v_u_45 + 1] = v60:Connect(v64)
			local v65 = v_u_44:GetPropertyChangedSignal("Anchored")
			local function v69()
				-- upvalues: (copy) v_u_44, (copy) p_u_40, (ref) v_u_8
				if v_u_44.Anchored then
					local v66 = p_u_40
					local v67 = v_u_8
					local v68 = os.clock() / 5
					v66(v67, 3, "Anchored\n1", ("PR:%s:%s:%d"):format("Anchored", "1", (math.floor(v68))))
				end
			end
			v_u_45[#v_u_45 + 1] = v65:Connect(v69)
			local function v78(p_u_70) -- name: watchCollide
				-- upvalues: (copy) v_u_43, (copy) p_u_40, (ref) v_u_8, (copy) v_u_45
				if p_u_70:IsA("BasePart") and p_u_70.CanCollide then
					local v71 = p_u_70:GetPropertyChangedSignal("CanCollide")
					local function v77()
						-- upvalues: (copy) p_u_70, (ref) v_u_43, (ref) p_u_40, (ref) v_u_8
						if not p_u_70.CanCollide and v_u_43.Health > 0 then
							local v72 = p_u_40
							local v73 = v_u_8
							local v74 = "CanCollide\n0\n" .. p_u_70.Name
							local v75 = p_u_70.Name
							local v76 = os.clock() / 5
							v72(v73, 3, v74, ("PR:CanCollide:%s:%d"):format(v75, (math.floor(v76))))
						end
					end
					v_u_45[#v_u_45 + 1] = v71:Connect(v77)
				end
			end
			for _, v79 in ipairs(p_u_42:GetChildren()) do
				v78(v79)
			end
			local v_u_80 = p_u_42:FindFirstChild("Animate")
			if v_u_80 and v_u_80:IsA("BaseScript") then
				local v81 = v_u_80:GetPropertyChangedSignal("Enabled")
				local function v85()
					-- upvalues: (copy) v_u_80, (copy) p_u_40, (ref) v_u_8
					if not v_u_80.Enabled then
						local v82 = p_u_40
						local v83 = v_u_8
						local v84 = os.clock() / 5
						v82(v83, 3, "Animate\n0", ("PR:%s:%s:%d"):format("Animate", "0", (math.floor(v84))))
					end
				end
				v_u_45[#v_u_45 + 1] = v81:Connect(v85)
				local v86 = v_u_80.AncestryChanged
				local function v91(_, p87)
					-- upvalues: (copy) p_u_42, (copy) v_u_43, (copy) p_u_40, (ref) v_u_8
					if p87 == nil and (p_u_42.Parent and v_u_43.Health > 0) then
						local v88 = p_u_40
						local v89 = v_u_8
						local v90 = os.clock() / 5
						v88(v89, 3, "Animate\n-1", "PR:Animate:removed:" .. math.floor(v90))
					end
				end
				v_u_45[#v_u_45 + 1] = v86:Connect(v91)
			end
		end
		if p_u_41.CheckStates ~= false then
			local v92 = v_u_43.StateEnabledChanged
			local function v97()
				-- upvalues: (ref) v_u_10, (copy) v_u_43, (copy) p_u_40, (ref) v_u_8
				for _, v93 in ipairs(v_u_10) do
					if not v_u_43:GetStateEnabled(v93) then
						continue
					end
					return
				end
				local v94 = p_u_40
				local v95 = v_u_8
				local v96 = os.clock() / 5
				v94(v95, 2, "Running/Freefall/Landed/Jumping disabled", "MV:STATES:" .. math.floor(v96))
			end
			v_u_45[#v_u_45 + 1] = v92:Connect(v97)
		end
		local v_u_98 = os.clock()
		local v_u_99 = nil
		local v_u_100 = nil
		local v_u_101 = 0
		local v_u_102 = 0
		local v_u_103 = 0
		local v_u_104 = 0
		local v_u_105 = RaycastParams.new()
		v_u_105.FilterType = Enum.RaycastFilterType.Exclude
		v_u_105.FilterDescendantsInstances = { p_u_42 }
		v_u_105.IgnoreWater = true
		local function v_u_118() -- name: floorBelow
			-- upvalues: (copy) v_u_43, (copy) v_u_44, (copy) p_u_41, (ref) v_u_3, (copy) v_u_105
			local v106 = v_u_43.HipHeight + v_u_44.Size.Y * 0.5 + (p_u_41.GroundMargin or 3)
			local v107 = v_u_44.Size.X
			local v108 = v_u_44.Size.Z
			local v109 = Vector3.new(v107, 0.2, v108)
			local v110 = v_u_3.Blockcast
			local v111 = v_u_3
			local v112 = v_u_44.CFrame
			local v113 = -v106
			local v114 = Vector3.new(0, v113, 0)
			local v115 = v_u_105
			local v116, v117 = pcall(v110, v111, v112, v109, v114, v115)
			return v116 and v117 and v117 or nil
		end
		local v_u_119 = nil
		local v_u_120 = 0
		local v_u_121 = 0
		local v_u_122 = 0
		if p_u_41.CheckInfiniteJump ~= false then
			local v123 = v_u_43.StateChanged
			local function v134(p124, p125)
				-- upvalues: (copy) v_u_98, (copy) p_u_41, (copy) v_u_43, (copy) v_u_44, (copy) p_u_42, (ref) v_u_13, (copy) v_u_118, (ref) v_u_119, (ref) v_u_120, (copy) p_u_40, (ref) v_u_8, (ref) v_u_11
				if p125 == Enum.HumanoidStateType.Jumping and p124 == Enum.HumanoidStateType.Freefall then
					local v126 = os.clock()
					if v126 - v_u_98 >= (p_u_41.SpawnGrace or 3) and not (v_u_43.SeatPart or (v_u_43.Sit or (v_u_43.PlatformStand or v_u_44.Anchored))) then
						local v127 = p_u_42
						for _, v128 in ipairs(v127:GetDescendants()) do
							if not v_u_13[v128.ClassName] then
								continue
							end
							v129 = true
						end
						local v129 = false
						if not v129 and (v_u_43.FloorMaterial == Enum.Material.Air and (not v_u_118() and (v_u_119 and v126 - v_u_119 > 0.25))) then
							v_u_120 = v_u_120 + 1
							if v_u_120 >= (p_u_41.InfiniteJumpStrikes or 2) then
								local v130 = p_u_40
								local v131 = v_u_8
								local v132 = ("InfiniteJump\n%d"):format(v_u_120)
								local v133 = os.clock() / 3
								v130(v131, 7, v132, "IJ:" .. math.floor(v133))
								v_u_120 = 0
								return
							end
						end
					end
				elseif v_u_11[p125] or (p125 == Enum.HumanoidStateType.Landed or (p125 == Enum.HumanoidStateType.Climbing or (p125 == Enum.HumanoidStateType.Swimming or p125 == Enum.HumanoidStateType.Seated))) then
					v_u_120 = 0
					v_u_119 = nil
				end
			end
			v_u_45[#v_u_45 + 1] = v123:Connect(v134)
		end
		local v135 = v_u_2.Heartbeat
		local function v173(p136)
			-- upvalues: (copy) v_u_44, (copy) v_u_43, (ref) v_u_99, (ref) v_u_100, (ref) v_u_19, (copy) v_u_98, (copy) p_u_41, (copy) p_u_42, (ref) v_u_13, (ref) v_u_12, (copy) v_u_118, (ref) v_u_119, (ref) v_u_120, (ref) v_u_39, (ref) v_u_121, (copy) p_u_40, (ref) v_u_8, (ref) v_u_122, (ref) v_u_11, (ref) v_u_101, (ref) v_u_102, (ref) v_u_103, (ref) v_u_1, (ref) v_u_3, (ref) v_u_104
			if v_u_44.Parent and (v_u_43.Health > 0 and (p136 > 0 and p136 <= 0.5)) then
				local v137 = v_u_44.Position
				local v138 = v_u_44.AssemblyLinearVelocity
				if v_u_19(v137) and v_u_19(v138) then
					local v139 = v_u_43:GetState()
					local v140
					if os.clock() - v_u_98 < (p_u_41.SpawnGrace or 3) or v_u_43.SeatPart ~= nil then
						v140 = true
					else
						v140 = v_u_43.Sit
						if not v140 then
							v140 = v_u_43.PlatformStand
							if not v140 then
								v140 = v_u_44.Anchored
								if not v140 then
									local v141 = p_u_42
									for _, v142 in ipairs(v141:GetDescendants()) do
										if not v_u_13[v142.ClassName] then
											continue
										end
										v140 = true
									end
									v140 = false
								end
							end
						end
					end
					if v140 or (v_u_43.FloorMaterial ~= Enum.Material.Air or (v_u_12[v139] or v_u_118())) then
						v_u_119 = nil
						v_u_120 = 0
					else
						v_u_119 = v_u_119 or os.clock()
					end
					if p_u_41.CheckAirSwim == false or (v140 or (v139 ~= Enum.HumanoidStateType.Swimming or (v_u_43.FloorMaterial ~= Enum.Material.Air or (v_u_118() or v_u_39(p_u_42, v_u_44))))) then
						local v143 = v_u_121 - p136 * 2
						v_u_121 = math.max(0, v143)
					else
						v_u_121 = v_u_121 + p136
						if v_u_121 >= (p_u_41.AirSwimTime or 1.4) then
							v_u_121 = 0
							local v144 = p_u_40
							local v145 = v_u_8
							local v146 = ("AirSwim\n%.1f"):format(v137.Y)
							local v147 = os.clock() / 3
							v144(v145, 8, v146, "AS:" .. math.floor(v147))
						end
					end
					local v148 = v_u_44.AssemblyAngularVelocity
					if v_u_19(v148) then
						if p_u_41.CheckFling == false or (v140 or v_u_12[v139]) then
							v_u_122 = 0
						else
							local v149 = v148.Magnitude
							if (p_u_41.FlingDampen or 100) < v149 then
								v_u_44.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							end
							if (p_u_41.MaxAngularVelocity or 180) < v149 then
								v_u_122 = v_u_122 + 1
								if v_u_122 >= (p_u_41.FlingSteps or 6) then
									v_u_122 = 0
									local v150 = p_u_40
									local v151 = v_u_8
									local v152 = ("Fling\n%.0f"):format(v149)
									local v153 = os.clock() / 3
									v150(v151, 9, v152, "FL:" .. math.floor(v153))
								end
							else
								local v154 = v_u_122 - 1
								v_u_122 = math.max(0, v154)
							end
						end
					else
						v_u_44.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end
					if p_u_41.CheckSpeed == false or (not v_u_99 or (v140 or not v_u_11[v139])) then
						v_u_101 = 0
						v_u_102 = 0
						v_u_103 = 0
					else
						local v155 = v137 - v_u_99
						local v156 = v_u_118()
						if v156 and v156.Instance then
							v155 = v155 - v156.Instance.AssemblyLinearVelocity * p136
						end
						local v157 = v155.X
						local v158 = v155.Z
						local v159 = Vector3.new(v157, 0, v158).Magnitude
						if (p_u_41.TeleportIgnore or 15) < v159 then
							v_u_101 = 0
							v_u_102 = 0
							v_u_103 = 0
						else
							v_u_101 = v_u_101 + v159
							v_u_102 = v_u_102 + p136
							if v_u_102 >= (p_u_41.SpeedWindow or 0.25) then
								local v160 = v_u_101 / v_u_102
								local v161 = v_u_1.LocalPlayer
								if (tonumber(v161:GetAttribute("SdyMaxSpeed")) or 16) * (p_u_41.SpeedTolerance or 1.35) + (p_u_41.SpeedSlack or 6) < v160 then
									v_u_103 = v_u_103 + 1
									if v_u_103 >= (p_u_41.SpeedWindows or 3) then
										local v162 = p_u_40
										local v163 = v_u_8
										local v164 = ("%.1f\n%.2f"):format(v160, v_u_43.WalkSpeed)
										local v165 = os.clock() / 1
										v162(v163, 4, v164, "SP:" .. math.floor(v165))
										v_u_103 = 0
									end
								else
									v_u_103 = 0
								end
								v_u_101 = 0
								v_u_102 = 0
							end
						end
					end
					local v166 = v_u_3.Gravity
					if p_u_41.CheckAir == false or (v140 or (v_u_12[v139] or (v166 < 50 or (v_u_43.FloorMaterial ~= Enum.Material.Air or v_u_118())))) then
						v_u_100 = nil
						v_u_104 = 0
					else
						local v167 = v138.Y
						if v_u_100 and (v_u_100 > -(p_u_41.FastFallGuard or 80) and p136 <= 0.25) then
							if v167 - (v_u_100 - v166 * p136) > (p_u_41.AirTolerance or 0.5) * v166 * p136 then
								v_u_104 = v_u_104 + 1
							else
								local v168 = v_u_104 - 1
								v_u_104 = math.max(0, v168)
							end
							if v_u_104 >= (p_u_41.AirSteps or 12) then
								local v169 = p_u_40
								local v170 = v_u_8
								local v171 = ("%d\n%.1f"):format(v_u_104, v167)
								local v172 = os.clock() / 2
								v169(v170, 5, v171, "AIR:" .. math.floor(v172))
								v_u_104 = 0
							end
						end
						v_u_100 = v167
					end
					v_u_99 = v137
				else
					v_u_99 = nil
					v_u_100 = nil
				end
			else
				v_u_99 = nil
				v_u_100 = nil
				return
			end
		end
		v_u_45[#v_u_45 + 1] = v135:Connect(v173)
		p_u_42.AncestryChanged:Connect(function(_, p174)
			-- upvalues: (copy) v_u_45
			if p174 == nil then
				for _, v175 in ipairs(v_u_45) do
					v175:Disconnect()
				end
			end
		end)
	end
end
local v_u_177 = {
	["HumanoidRootPart"] = true,
	["Head"] = true,
	["UpperTorso"] = true,
	["Torso"] = true,
	["LowerTorso"] = true
}
local function v_u_205(p_u_178, p179) -- name: watchOthers
	-- upvalues: (copy) v_u_1, (copy) v_u_177, (copy) v_u_6
	local v_u_180 = v_u_1.LocalPlayer
	local v_u_181 = p179.Growth or 1.25
	local function v_u_194(p_u_182, p_u_183) -- name: watchPart
		-- upvalues: (ref) v_u_177, (copy) v_u_181, (copy) p_u_178, (ref) v_u_6
		if v_u_177[p_u_183.Name] and p_u_183:IsA("BasePart") then
			local v_u_184 = p_u_183.Size.Magnitude
			p_u_183:GetPropertyChangedSignal("Size"):Connect(function()
				-- upvalues: (copy) p_u_183, (ref) v_u_184, (ref) v_u_181, (ref) p_u_178, (ref) v_u_6, (copy) p_u_182
				local v185 = p_u_183.Size.Magnitude
				if v_u_184 * v_u_181 < v185 then
					local v186 = p_u_183.Size
					local v187 = p_u_178
					local v188 = v_u_6.CODES.HITBOX
					local v189 = ("%d\n%s\n%.2f,%.2f,%.2f"):format(p_u_182.UserId, p_u_183.Name, v186.X, v186.Y, v186.Z)
					local v190 = p_u_182.UserId
					local v191 = p_u_183.Name
					local v192 = os.clock() / 5
					v187(v188, 1, v189, ("HB:%d:%s:%d"):format(v190, v191, (math.floor(v192))))
				else
					local v193 = v_u_184
					v_u_184 = math.max(v193, v185)
				end
			end)
		end
	end
	local function v_u_199(p_u_195, p196) -- name: watchChar
		-- upvalues: (copy) v_u_194
		for _, v197 in ipairs(p196:GetChildren()) do
			v_u_194(p_u_195, v197)
		end
		p196.ChildAdded:Connect(function(p198)
			-- upvalues: (ref) v_u_194, (copy) p_u_195
			v_u_194(p_u_195, p198)
		end)
	end
	local function v202(p_u_200) -- name: watchPlayer
		-- upvalues: (copy) v_u_180, (copy) v_u_199
		if p_u_200 ~= v_u_180 then
			if p_u_200.Character then
				v_u_199(p_u_200, p_u_200.Character)
			end
			p_u_200.CharacterAdded:Connect(function(p201)
				-- upvalues: (ref) v_u_199, (copy) p_u_200
				v_u_199(p_u_200, p201)
			end)
		end
	end
	for _, v_u_203 in ipairs(v_u_1:GetPlayers()) do
		if v_u_203 == v_u_180 then
			continue
		end
		if v_u_203.Character then
			v_u_199(v_u_203, v_u_203.Character)
		end
		v_u_203.CharacterAdded:Connect(function(p204)
			-- upvalues: (copy) v_u_199, (copy) v_u_203
			v_u_199(v_u_203, p204)
		end)
	end
	v_u_1.PlayerAdded:Connect(v202)
end
function v7.start(p_u_206, p_u_207, p_u_208) -- name: start
	-- upvalues: (copy) v_u_205, (copy) v_u_1, (copy) v_u_3, (copy) v_u_8, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6, (copy) v_u_176
	local v209 = p_u_207.Detections.HitboxExpander
	if v209 and v209.Enabled then
		v_u_205(p_u_206, v209)
	end
	local v_u_210 = p_u_207.Detections.ClientMover
	if v_u_210 and v_u_210.Enabled then
		local v_u_211 = v_u_1.LocalPlayer
		if v_u_211 then
			if v_u_210.CheckProperties ~= false then
				v_u_3:GetPropertyChangedSignal("Gravity"):Connect(function()
					-- upvalues: (copy) p_u_206, (ref) v_u_8, (ref) v_u_3
					local v212 = p_u_206
					local v213 = v_u_8
					local v214 = 3
					local v215 = "Gravity\n"
					local v216 = v_u_3.Gravity
					local v217
					if type(v216) == "boolean" then
						v217 = v216 and "1" or "0"
					else
						v217 = (type(v216) ~= "number" or (v216 ~= v216 or math.abs(v216) == (1 / 0))) and "0.00" or ("%.2f"):format(v216)
					end
					local v218 = v215 .. v217
					local v219 = "PR:Gravity:%s:%d"
					local v220 = v_u_3.Gravity
					local v221
					if type(v220) == "boolean" then
						v221 = v220 and "1" or "0"
					else
						v221 = (type(v220) ~= "number" or (v220 ~= v220 or math.abs(v220) == (1 / 0))) and "0.00" or ("%.2f"):format(v220)
					end
					local v222 = os.clock() / 5
					v212(v213, v214, v218, v219:format(v221, (math.floor(v222))))
				end)
			end
			local function v228()
				-- upvalues: (ref) v_u_4, (copy) p_u_208, (ref) v_u_5
				v_u_4:BindActionAtPriority("SdyBlockFreecamMacro", function(_, p223)
					-- upvalues: (ref) p_u_208, (ref) v_u_5
					if p223 == Enum.UserInputState.Begin then
						local v224
						if p_u_208 then
							local v225 = p_u_208.freecamAllowed
							if type(v225) == "function" then
								local v226 = p_u_208.freecamAllowed
								local v227
								v224, v227 = pcall(v226)
								if v224 then
									v224 = v227 == true
								end
							else
								v224 = false
							end
						else
							v224 = false
						end
						if not v224 and (v_u_5:IsKeyDown(Enum.KeyCode.LeftShift) or v_u_5:IsKeyDown(Enum.KeyCode.RightShift)) then
							return Enum.ContextActionResult.Sink
						end
					end
					return Enum.ContextActionResult.Pass
				end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.P)
			end
			pcall(v228)
			local v_u_229 = {
				{ Enum.KeyCode.W, "f", 1 },
				{ Enum.KeyCode.S, "f", -1 },
				{ Enum.KeyCode.D, "r", 1 },
				{ Enum.KeyCode.A, "r", -1 },
				{ Enum.KeyCode.E, "u", 1 },
				{ Enum.KeyCode.Q, "u", -1 }
			}
			local v_u_230 = 0
			local v_u_231 = 0
			local v_u_232 = {
				["t"] = 0,
				["match"] = 0,
				["moved"] = 0,
				["lastCam"] = nil,
				["charStart"] = nil,
				["hits"] = 0
			}
			local function v_u_242(p_u_233, p_u_234, p_u_235, p236) -- name: flagFreecam
				-- upvalues: (ref) v_u_230, (copy) p_u_206, (ref) v_u_8
				local v237 = os.clock()
				if v237 - v_u_230 >= 3 then
					v_u_230 = v237
					local v238 = p_u_206
					local v239 = v_u_8
					local v240 = ("Freecam\n%.0f"):format(p236)
					local v241 = os.clock() / 3
					v238(v239, 6, v240, ("FC:%d"):format((math.floor(v241))))
				end
				pcall(function()
					-- upvalues: (copy) p_u_233, (copy) p_u_234, (copy) p_u_235
					p_u_233.CameraType = Enum.CameraType.Custom
					p_u_233.CameraSubject = p_u_234
					p_u_233.CFrame = p_u_235.CFrame * CFrame.new(0, 2, 10)
				end)
			end
			local v_u_243 = 0
			local v_u_244 = 0
			local v_u_245 = nil
			local v_u_246 = 0
			local v_u_247 = 0
			local v_u_248 = 0
			local v_u_249 = nil
			local v_u_250 = 0
			v_u_2.RenderStepped:Connect(function(p251)
				-- upvalues: (copy) p_u_208, (ref) v_u_2, (copy) v_u_211, (ref) v_u_3, (copy) v_u_210, (ref) v_u_231, (copy) v_u_242, (copy) v_u_232, (copy) v_u_229, (ref) v_u_5, (copy) p_u_207, (ref) v_u_1, (ref) v_u_245, (ref) v_u_243, (ref) v_u_246, (ref) v_u_244, (copy) p_u_206, (ref) v_u_6, (ref) v_u_249, (ref) v_u_247, (ref) v_u_250, (ref) v_u_248
				local v252
				if p_u_208 then
					local v253 = p_u_208.freecamAllowed
					if type(v253) == "function" then
						local v254 = p_u_208.freecamAllowed
						local v255
						v252, v255 = pcall(v254)
						if v252 then
							v252 = v255 == true
						end
					else
						v252 = false
					end
				else
					v252 = false
				end
				if not v252 then
					local v256 = v_u_2.UnbindFromRenderStep
					local v257 = v_u_2
					pcall(v256, v257, "Freecam")
				end
				local v258 = v_u_211.Character
				local v259
				if v258 then
					v259 = v258:FindFirstChild("HumanoidRootPart")
				else
					v259 = v258
				end
				if v258 then
					v258 = v258:FindFirstChildOfClass("Humanoid")
				end
				local v260 = v_u_3.CurrentCamera
				if v252 or (not v259 or (not v258 or (v258.Health <= 0 or (not v260 or v258.SeatPart)))) then
					v_u_231 = 0
					v_u_232.hits = 0
					v_u_232.charStart = nil
				else
					local v261 = (v_u_211.CameraMaxZoomDistance or 128) + v258.CameraOffset.Magnitude + (v_u_210.FreecamExtraDistance or 15)
					local v262 = v260.CFrame.Position
					local v263 = v260.CameraSubject
					local v264
					if v263 and (v263:IsA("Humanoid") and v263.RootPart) then
						v264 = v263.RootPart.Position
					elseif v263 and v263:IsA("BasePart") then
						v264 = v263.Position
					else
						v264 = v259.Position
					end
					local v265 = (v262 - v264).Magnitude
					if v260.CameraType == Enum.CameraType.Custom and v261 < v265 then
						v_u_231 = v_u_231 + 1
						if v_u_231 >= 3 then
							v_u_231 = 0
							v_u_242(v260, v258, v259, v265)
						end
					else
						v_u_231 = 0
					end
					if not v_u_232.charStart then
						local v266 = v259.Position
						local v267 = v_u_232
						local v268 = v_u_232
						local v269 = v_u_232
						local v270 = v_u_232
						v_u_232.t = 0
						v267.match = 0
						v268.moved = 0
						v269.lastCam = nil
						v270.charStart = v266
					end
					if v_u_232.lastCam and (p251 > 0 and p251 < 0.5) then
						local v271 = v262 - v_u_232.lastCam
						local v272 = v271.Magnitude
						local v273 = v_u_232
						v273.moved = v273.moved + v272
						if v272 > 0.01 then
							local v274 = v260.CFrame
							local v275 = Vector3.new(0, 0, 0)
							for _, v276 in ipairs(v_u_229) do
								if not v_u_5:IsKeyDown(v276[1]) then
									continue
								end
								v275 = v275 + (v276[2] == "f" and v274.LookVector or (v276[2] == "r" and (v274.RightVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0))) * v276[3]
							end
							if v275.Magnitude > 0.01 and v271.Unit:Dot(v275.Unit) > 0.7 then
								local v277 = v_u_232
								v277.match = v277.match + v272
							end
						end
						local v278 = v_u_232
						v278.t = v278.t + p251
					end
					v_u_232.lastCam = v262
					if v_u_232.t >= 1 then
						local v279 = (v259.Position - v_u_232.charStart).Magnitude
						local v280
						if v261 < v265 and (v279 < 2 and v_u_232.match >= (v_u_210.FreecamMinMove or 6)) then
							v280 = v_u_232.match >= v_u_232.moved * 0.6
						else
							v280 = false
						end
						if v280 then
							local v281 = v_u_232
							v281.hits = v281.hits + 1
							if v_u_232.hits >= (v_u_210.FreecamWindows or 3) then
								v_u_232.hits = 0
								v_u_242(v260, v258, v259, v265)
							end
						else
							v_u_232.hits = 0
						end
						local v282 = v259.Position
						local v283 = v_u_232
						local v284 = v_u_232
						local v285 = v_u_232
						local v286 = v_u_232
						v_u_232.t = 0
						v283.match = 0
						v284.moved = 0
						v285.lastCam = nil
						v286.charStart = v282
					end
				end
				local v287 = p_u_207.Detections.Aimbot
				if v287 and (v287.Enabled and (v259 and (v258 and (v258.Health > 0 and (v260 and (p251 and (p251 > 0 and p251 < 0.1))))))) then
					local v288 = v260.CFrame.Position
					local v289 = v260.CFrame.LookVector
					local v290 = (1 / 0)
					local v291 = nil
					local v292 = 0
					for _, v293 in ipairs(v_u_1:GetPlayers()) do
						local v294
						if v293 == v_u_211 then
							v294 = nil
						else
							v294 = v293.Character or nil
						end
						local v295
						if v294 then
							v295 = v294:FindFirstChildOfClass("Humanoid")
						else
							v295 = v294
						end
						local v296
						if v294 then
							v296 = v294:FindFirstChild("HumanoidRootPart")
						else
							v296 = v294
						end
						if not v295 or (v295.Health <= 0 or not v296) then
							continue
						end
						local v297 = v296.AssemblyLinearVelocity - v259.AssemblyLinearVelocity
						local v298 = { v296 }
						local v299 = v294:FindFirstChild("Head")
						if v299 and v299:IsA("BasePart") then
							v298[2] = v299
						end
						for _, v300 in ipairs(v298) do
							local v301 = v300.Position - v288
							local v302 = v301.Magnitude
							if v302 <= 6 or v302 >= 350 then
								continue
							end
							local v303 = v301 / v302
							local v304 = (v297 - v303 * v297:Dot(v303)).Magnitude
							local v305 = v289:Dot(v303)
							local v306 = math.clamp(v305, -1, 1)
							local v307 = math.acos(v306)
							if v307 >= v290 then
								continue
							end
							v292 = v304
							v291 = v293
							v290 = v307
						end
					end
					local v308 = os.clock()
					local v309
					if v291 and (v290 < (v287.LockAngle or 0.00012) and ((v287.MinTangential or 5) < v292 and v291)) then
						v309 = v291
					else
						v309 = nil
					end
					if v309 and v309 == v_u_245 then
						v_u_243 = v_u_243 + 1
						if v_u_243 >= (v287.LockFrames or 50) then
							v_u_243 = 0
							if v308 - v_u_246 > 20 then
								v_u_244 = 0
							end
							v_u_246 = v308
							v_u_244 = v_u_244 + 1
							if v_u_244 >= (v287.Strikes or 3) then
								v_u_244 = 0
								local v310 = p_u_206
								local v311 = v_u_6.CODES.AIMBOT
								local v312 = v309.Name
								local v313 = v309.UserId
								local v314 = os.clock() / 5
								v310(v311, 1, v312, ("AIM:%d:%d"):format(v313, (math.floor(v314))))
							end
						end
					else
						v_u_245 = v309
						v_u_243 = v309 and 1 or 0
					end
					if not v291 or (v290 >= (v287.SoftAngle or 0.002) or ((v287.SoftMinTangential or 8) >= v292 or not v291)) then
						v291 = nil
					end
					if v291 and v291 == v_u_249 then
						v_u_247 = v_u_247 + p251
						if v_u_247 >= (v287.SoftTime or 1.5) then
							v_u_247 = 0
							if v308 - v_u_250 > (v287.SoftWindow or 30) then
								v_u_248 = 0
							end
							v_u_250 = v308
							v_u_248 = v_u_248 + 1
							if v_u_248 >= (v287.SoftStrikes or 4) then
								v_u_248 = 0
								local v315 = p_u_206
								local v316 = v_u_6.CODES.AIMBOT
								local v317 = v291.Name
								local v318 = v291.UserId
								local v319 = os.clock() / 5
								v315(v316, 2, v317, ("AIMS:%d:%d"):format(v318, (math.floor(v319))))
								return
							end
						end
					else
						v_u_249 = v291
						v_u_247 = 0
					end
				end
			end)
			if v_u_211.Character then
				task.spawn(v_u_176, p_u_206, v_u_210, v_u_211.Character)
			end
			v_u_211.CharacterAdded:Connect(function(p320)
				-- upvalues: (ref) v_u_176, (copy) p_u_206, (copy) v_u_210
				v_u_176(p_u_206, v_u_210, p320)
			end)
		end
	else
		return
	end
end
return table.freeze(v7)