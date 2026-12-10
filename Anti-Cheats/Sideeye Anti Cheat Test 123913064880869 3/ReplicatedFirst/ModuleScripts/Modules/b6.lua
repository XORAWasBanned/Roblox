-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.b6
-- Movement, physics/property tamper, freecam, hitbox expander, and aimbot detections

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")

local Shared = require(script.Parent.Parent.Shared.u5)

local MovementAndCombat = {}
local MOVER_CODE = Shared.CODES.MOVER

local WATCHED_HUMANOID_PROPS = {
	"WalkSpeed",
	"JumpPower",
	"JumpHeight",
	"HipHeight",
}

local CORE_MOVEMENT_STATES = {
	Enum.HumanoidStateType.Running,
	Enum.HumanoidStateType.Freefall,
	Enum.HumanoidStateType.Landed,
	Enum.HumanoidStateType.Jumping,
}

local GROUNDED_STATES = {
	[Enum.HumanoidStateType.Running] = true,
	[Enum.HumanoidStateType.RunningNoPhysics] = true,
}

local EXEMPT_STATES = {
	[Enum.HumanoidStateType.Climbing] = true,
	[Enum.HumanoidStateType.Swimming] = true,
	[Enum.HumanoidStateType.Seated] = true,
	[Enum.HumanoidStateType.Physics] = true,
	[Enum.HumanoidStateType.Ragdoll] = true,
	[Enum.HumanoidStateType.FallingDown] = true,
	[Enum.HumanoidStateType.GettingUp] = true,
	[Enum.HumanoidStateType.Dead] = true,
}

local BODY_MOVER_CLASSES = {
	BodyVelocity = true,
	BodyGyro = true,
	BodyPosition = true,
	BodyAngularVelocity = true,
	BodyThrust = true,
	LinearVelocity = true,
	AngularVelocity = true,
	AlignPosition = true,
	AlignOrientation = true,
	VectorForce = true,
}

local function noop() end

local function isValidVec3(v: any): boolean
	return typeof(v) == "Vector3"
		and v.X == v.X and v.Y == v.Y and v.Z == v.Z
		and math.abs(v.X) < 10000000
		and math.abs(v.Y) < 10000000
		and math.abs(v.Z) < 10000000
end

local function isCharacterInWater(character: Model, rootPart: BasePart): boolean
	local pos = rootPart.Position
	if not isValidVec3(pos) then
		return false
	end

	local region = Region3.new(pos - Vector3.new(4, 6, 4), pos + Vector3.new(4, 4, 4)):ExpandToGrid(4)
	local okVoxels, voxels = pcall(function()
		return Workspace.Terrain:ReadVoxels(region, 4)
	end)
	if okVoxels and voxels then
		local size = voxels.Size
		for x = 1, size.X do
			for y = 1, size.Y do
				for z = 1, size.Z do
					if voxels[x][y][z] == Enum.Material.Water then
						return true
					end
				end
			end
		end
	end

	local okParts, inWaterPart = pcall(function()
		local params = OverlapParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { character }

		local parts = Workspace:GetPartBoundsInBox(rootPart.CFrame, rootPart.Size + Vector3.new(4, 6, 4), params)
		for _, part in ipairs(parts) do
			if part.Material == Enum.Material.Water or string.find(string.lower(part.Name), "water", 1, true) then
				return true
			end
		end
		return false
	end)

	return (okParts and inWaterPart) or false
end

local activeCharacterStep: ((number) -> ())? = nil

local function formatPropertyVal(val: any): string
	if type(val) == "boolean" then
		return val and "1" or "0"
	elseif type(val) == "number" and val == val and math.abs(val) ~= math.huge then
		return ("%.2f"):format(val)
	end
	return "0.00"
end

local function watchLocalCharacter(
	report: (number, number, string?, string?) -> (),
	cfg: any,
	character: Model
)
	local humanoid = character:WaitForChild("Humanoid", 10) :: Humanoid?
	local rootPart = character:WaitForChild("HumanoidRootPart", 10) :: BasePart?
	if not (humanoid and rootPart) then
		return
	end

	local bodyMoverCount = 0
	local connections: { RBXScriptConnection } = {}
	local isAlive = true

	for _, desc in ipairs(character:GetDescendants()) do
		if BODY_MOVER_CLASSES[desc.ClassName] then
			bodyMoverCount += 1
		end
	end

	local lastMoverRecount = os.clock()

	table.insert(connections, character.DescendantAdded:Connect(function(desc)
		if BODY_MOVER_CLASSES[desc.ClassName] then
			bodyMoverCount += 1
		end
	end))

	table.insert(connections, character.DescendantRemoving:Connect(function(desc)
		if BODY_MOVER_CLASSES[desc.ClassName] then
			bodyMoverCount = math.max(0, bodyMoverCount - 1)
		end
	end))

	-- Property tamper monitoring
	if cfg.CheckProperties ~= false then
		local queuedNumbers = {}

		local function queueNumericChange(propName: string)
			local val = (humanoid :: any)[propName]
			if type(val) ~= "number" or val ~= val then
				return
			end

			local existing = queuedNumbers[propName]
			if existing == nil then
				queuedNumbers[propName] = val
				task.delay(1, function()
					local peak = queuedNumbers[propName]
					queuedNumbers[propName] = nil
					if isAlive and peak ~= nil then
						report(
							MOVER_CODE,
							3,
							propName .. "\n" .. formatPropertyVal(peak),
							("PR:%s:%d"):format(propName, math.floor(os.clock()))
						)
					end
				end)
			elseif val > existing then
				queuedNumbers[propName] = val
			end
		end

		for _, propName in ipairs(WATCHED_HUMANOID_PROPS) do
			table.insert(connections, humanoid:GetPropertyChangedSignal(propName):Connect(function()
				queueNumericChange(propName)
			end))
		end

		table.insert(connections, humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
			if humanoid.PlatformStand then
				report(MOVER_CODE, 3, "PlatformStand\n1", ("PR:PlatformStand:1:%d"):format(math.floor(os.clock() / 5)))
			end
		end))

		table.insert(connections, rootPart:GetPropertyChangedSignal("Anchored"):Connect(function()
			if rootPart.Anchored then
				report(MOVER_CODE, 3, "Anchored\n1", ("PR:Anchored:1:%d"):format(math.floor(os.clock() / 5)))
			end
		end))

		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("BasePart") and child.CanCollide then
				table.insert(connections, child:GetPropertyChangedSignal("CanCollide"):Connect(function()
					if not child.CanCollide and humanoid.Health > 0 then
						report(
							MOVER_CODE,
							3,
							"CanCollide\n0\n" .. child.Name,
							("PR:CanCollide:%s:%d"):format(child.Name, math.floor(os.clock() / 5))
						)
					end
				end))
			end
		end

		local animateScript = character:FindFirstChild("Animate")
		if animateScript and animateScript:IsA("BaseScript") then
			table.insert(connections, animateScript:GetPropertyChangedSignal("Enabled"):Connect(function()
				if not animateScript.Enabled then
					report(MOVER_CODE, 3, "Animate\n0", ("PR:Animate:0:%d"):format(math.floor(os.clock() / 5)))
				end
			end))

			table.insert(connections, animateScript.AncestryChanged:Connect(function(_, newParent)
				if newParent == nil and character.Parent and humanoid.Health > 0 then
					report(MOVER_CODE, 3, "Animate\n-1", "PR:Animate:removed:" .. math.floor(os.clock() / 5))
				end
			end))
		end
	end

	-- Disabled core movement states check
	if cfg.CheckStates ~= false then
		table.insert(connections, humanoid.StateEnabledChanged:Connect(function()
			for _, state in ipairs(CORE_MOVEMENT_STATES) do
				if humanoid:GetStateEnabled(state) then
					return
				end
			end
			report(MOVER_CODE, 2, "Running/Freefall/Landed/Jumping disabled", "MV:STATES:" .. math.floor(os.clock() / 5))
		end))
	end

	local spawnTime = os.clock()
	local lastPosition: Vector3? = nil
	local lastVerticalVel: number? = nil

	local speedDistAccum = 0
	local speedTimeAccum = 0
	local speedStrikes = 0
	local airHoverStrikes = 0

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = { character }
	rayParams.IgnoreWater = true

	local stepId = 0
	local cachedFloorStep = -1
	local cachedFloorClock = -math.huge
	local cachedFloorResult: RaycastResult? = nil

	local function getFloorBelow(maxCacheAge: number?): RaycastResult?
		if cachedFloorStep == stepId then
			return cachedFloorResult
		end
		local now = os.clock()
		if maxCacheAge and (now - cachedFloorClock) <= maxCacheAge then
			return cachedFloorResult
		end

		local rayDist = humanoid.HipHeight + rootPart.Size.Y * 0.5 + (cfg.GroundMargin or 3)
		local boxSize = Vector3.new(rootPart.Size.X, 0.2, rootPart.Size.Z)
		local ok, result = pcall(Workspace.Blockcast, Workspace, rootPart.CFrame, boxSize, Vector3.new(0, -rayDist, 0), rayParams)

		cachedFloorResult = (ok and result) or nil
		cachedFloorStep = stepId
		cachedFloorClock = now
		return cachedFloorResult
	end

	local airborneSince: number? = nil
	local infJumpStrikes = 0
	local airSwimAccum = 0
	local flingStrikes = 0

	local function recountBodyMovers()
		local now = os.clock()
		if now - lastMoverRecount > 2 then
			lastMoverRecount = now
			local count = 0
			for _, desc in ipairs(character:GetDescendants()) do
				if BODY_MOVER_CLASSES[desc.ClassName] then
					count += 1
				end
			end
			bodyMoverCount = count
		end
	end

	-- Infinite jump check
	if cfg.CheckInfiniteJump ~= false then
		table.insert(connections, humanoid.StateChanged:Connect(function(oldState, newState)
			if newState == Enum.HumanoidStateType.Jumping and oldState == Enum.HumanoidStateType.Freefall then
				local now = os.clock()
				if (now - spawnTime) < (cfg.SpawnGrace or 3)
					or humanoid.SeatPart
					or humanoid.Sit
					or humanoid.PlatformStand
					or rootPart.Anchored
				then
					return
				end

				recountBodyMovers()
				if bodyMoverCount <= 0
					and humanoid.FloorMaterial == Enum.Material.Air
					and not getFloorBelow()
					and airborneSince
					and (now - airborneSince) > 0.25
				then
					infJumpStrikes += 1
					if infJumpStrikes >= (cfg.InfiniteJumpStrikes or 2) then
						report(
							MOVER_CODE,
							7,
							("InfiniteJump\n%d"):format(infJumpStrikes),
							"IJ:" .. math.floor(os.clock() / 3)
						)
						infJumpStrikes = 0
					end
				end
			elseif GROUNDED_STATES[newState]
				or newState == Enum.HumanoidStateType.Landed
				or newState == Enum.HumanoidStateType.Climbing
				or newState == Enum.HumanoidStateType.Swimming
				or newState == Enum.HumanoidStateType.Seated
			then
				infJumpStrikes = 0
				airborneSince = nil
			end
		end))
	end

	local function stepPhysics(dt: number)
		stepId += 1
		if not (rootPart.Parent and humanoid.Health > 0 and dt > 0 and dt <= 0.5) then
			lastPosition = nil
			lastVerticalVel = nil
			return
		end

		local pos = rootPart.Position
		local vel = rootPart.AssemblyLinearVelocity
		if not (isValidVec3(pos) and isValidVec3(vel)) then
			lastPosition = nil
			lastVerticalVel = nil
			return
		end

		local state = humanoid:GetState()
		local isExempt = (os.clock() - spawnTime) < (cfg.SpawnGrace or 3)
			or humanoid.SeatPart ~= nil
			or humanoid.Sit
			or humanoid.PlatformStand
			or rootPart.Anchored

		if not isExempt then
			recountBodyMovers()
			if bodyMoverCount > 0 then
				isExempt = true
			end
		end

		local inAir = humanoid.FloorMaterial == Enum.Material.Air
		local isFreeAirborne = (not isExempt) and inAir and (not EXEMPT_STATES[state]) and (not getFloorBelow())

		if isFreeAirborne then
			airborneSince = airborneSince or os.clock()
		else
			airborneSince = nil
			infJumpStrikes = 0
		end

		-- Air-swim detection
		if cfg.CheckAirSwim ~= false
			and not isExempt
			and state == Enum.HumanoidStateType.Swimming
			and inAir
			and not getFloorBelow()
			and not isCharacterInWater(character, rootPart)
		then
			airSwimAccum += dt
			if airSwimAccum >= (cfg.AirSwimTime or 1.4) then
				airSwimAccum = 0
				report(MOVER_CODE, 8, ("AirSwim\n%.1f"):format(pos.Y), "AS:" .. math.floor(os.clock() / 3))
			end
		else
			airSwimAccum = math.max(0, airSwimAccum - dt * 2)
		end

		-- Fling / spin exploit detection
		local angVel = rootPart.AssemblyAngularVelocity
		if isValidVec3(angVel) then
			if cfg.CheckFling ~= false and not isExempt and not EXEMPT_STATES[state] then
				local angSpeed = angVel.Magnitude
				if angSpeed > (cfg.FlingDampen or 100) then
					rootPart.AssemblyAngularVelocity = Vector3.zero
				end
				if angSpeed > (cfg.MaxAngularVelocity or 180) then
					flingStrikes += 1
					if flingStrikes >= (cfg.FlingSteps or 6) then
						flingStrikes = 0
						report(MOVER_CODE, 9, ("Fling\n%.0f"):format(angSpeed), "FL:" .. math.floor(os.clock() / 3))
					end
				else
					flingStrikes = math.max(0, flingStrikes - 1)
				end
			else
				flingStrikes = 0
			end
		else
			rootPart.AssemblyAngularVelocity = Vector3.zero
		end

		-- Horizontal walkspeed detection
		if cfg.CheckSpeed ~= false and lastPosition and not isExempt and GROUNDED_STATES[state] then
			local delta = pos - lastPosition
			local floorHit = getFloorBelow(0.1)
			if floorHit and floorHit.Instance then
				delta -= floorHit.Instance.AssemblyLinearVelocity * dt
			end

			local horizDist = Vector3.new(delta.X, 0, delta.Z).Magnitude
			if horizDist > (cfg.TeleportIgnore or 15) then
				speedDistAccum = 0
				speedTimeAccum = 0
				speedStrikes = 0
			else
				speedDistAccum += horizDist
				speedTimeAccum += dt
				if speedTimeAccum >= (cfg.SpeedWindow or 0.25) then
					local avgSpeed = speedDistAccum / speedTimeAccum
					local serverMax = tonumber(Players.LocalPlayer:GetAttribute("SdyMaxSpeed")) or 16
					local limit = serverMax * (cfg.SpeedTolerance or 1.35) + (cfg.SpeedSlack or 6)

					if avgSpeed > limit then
						speedStrikes += 1
						if speedStrikes >= (cfg.SpeedWindows or 3) then
							report(
								MOVER_CODE,
								4,
								("%.1f\n%.2f"):format(avgSpeed, humanoid.WalkSpeed),
								"SP:" .. math.floor(os.clock())
							)
							speedStrikes = 0
						end
					else
						speedStrikes = 0
					end

					speedDistAccum = 0
					speedTimeAccum = 0
				end
			end
		else
			speedDistAccum = 0
			speedTimeAccum = 0
			speedStrikes = 0
		end

		-- Fly / anti-gravity detection
		local gravity = Workspace.Gravity
		if cfg.CheckAir ~= false and isFreeAirborne and gravity >= 50 then
			local vy = vel.Y
			if lastVerticalVel and lastVerticalVel > -(cfg.FastFallGuard or 80) and dt <= 0.25 then
				local expectedVy = lastVerticalVel - gravity * dt
				if (vy - expectedVy) > (cfg.AirTolerance or 0.5) * gravity * dt then
					airHoverStrikes += 1
				else
					airHoverStrikes = math.max(0, airHoverStrikes - 1)
				end

				if airHoverStrikes >= (cfg.AirSteps or 12) then
					report(
						MOVER_CODE,
						5,
						("%d\n%.1f"):format(airHoverStrikes, vy),
						"AIR:" .. math.floor(os.clock() / 2)
					)
					airHoverStrikes = 0
				end
			end
			lastVerticalVel = vy
		else
			lastVerticalVel = nil
			airHoverStrikes = 0
		end

		lastPosition = pos
	end

	activeCharacterStep = stepPhysics

	character.AncestryChanged:Connect(function(_, newParent)
		if newParent == nil then
			isAlive = false
			if activeCharacterStep == stepPhysics then
				activeCharacterStep = nil
			end
			for _, conn in ipairs(connections) do
				conn:Disconnect()
			end
		end
	end)
end

-- Hitbox Expander Detection on Other Players
local MONITORED_LIMBS = {
	HumanoidRootPart = true,
	Head = true,
	UpperTorso = true,
	Torso = true,
	LowerTorso = true,
}

local function watchOtherPlayersHitboxes(report: (number, number, string?, string?) -> (), cfg: any)
	local lp = Players.LocalPlayer
	local growthThreshold = cfg.Growth or 1.25

	local function watchLimb(player: Player, part: Instance)
		if not (MONITORED_LIMBS[part.Name] and part:IsA("BasePart")) then
			return
		end

		local maxRecordedMag = part.Size.Magnitude
		part:GetPropertyChangedSignal("Size"):Connect(function()
			local currentMag = part.Size.Magnitude
			if currentMag > maxRecordedMag * growthThreshold then
				local sz = part.Size
				report(
					Shared.CODES.HITBOX,
					1,
					("%d\n%s\n%.2f,%.2f,%.2f"):format(player.UserId, part.Name, sz.X, sz.Y, sz.Z),
					("HB:%d:%s:%d"):format(player.UserId, part.Name, math.floor(os.clock() / 5))
				)
			else
				maxRecordedMag = math.max(maxRecordedMag, currentMag)
			end
		end)
	end

	local function watchCharacter(player: Player, char: Model)
		for _, child in ipairs(char:GetChildren()) do
			watchLimb(player, child)
		end
		char.ChildAdded:Connect(function(child)
			watchLimb(player, child)
		end)
	end

	local function onPlayerAdded(player: Player)
		if player == lp then
			return
		end
		if player.Character then
			watchCharacter(player, player.Character)
		end
		player.CharacterAdded:Connect(function(char)
			watchCharacter(player, char)
		end)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		onPlayerAdded(player)
	end
	Players.PlayerAdded:Connect(onPlayerAdded)
end

function MovementAndCombat.start(report: (number, number, string?, string?) -> (), config: any, networkMod: any)
	local beatMover = Shared.claim(8) or noop

	local hitboxCfg = config.Detections.HitboxExpander
	if hitboxCfg and hitboxCfg.Enabled then
		watchOtherPlayersHitboxes(report, hitboxCfg)
	end

	local moverCfg = config.Detections.ClientMover
	local lp = Players.LocalPlayer

	if not (moverCfg and moverCfg.Enabled and lp) then
		task.spawn(function()
			while true do
				beatMover()
				task.wait(5)
			end
		end)
		return
	end

	if moverCfg.CheckProperties ~= false then
		local queuedGravity: number? = nil
		Workspace:GetPropertyChangedSignal("Gravity"):Connect(function()
			local g = Workspace.Gravity
			if queuedGravity == nil then
				queuedGravity = g
				task.delay(1, function()
					local minGrav = queuedGravity
					queuedGravity = nil
					if minGrav ~= nil then
						report(
							MOVER_CODE,
							3,
							"Gravity\n" .. formatPropertyVal(minGrav),
							("PR:Gravity:%d"):format(math.floor(os.clock()))
						)
					end
				end)
			elseif g < queuedGravity then
				queuedGravity = g
			end
		end)
	end

	local function isFreecamPermitted(): boolean
		if networkMod and type(networkMod.freecamAllowed) == "function" then
			local ok, allowed = pcall(networkMod.freecamAllowed)
			return ok and allowed == true
		end
		return false
	end

	-- Block Shift+P default Roblox freecam shortcut unless permitted
	pcall(function()
		ContextActionService:BindActionAtPriority("SdyBlockFreecamMacro", function(_, inputState)
			if inputState == Enum.UserInputState.Begin then
				if not isFreecamPermitted()
					and (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))
				then
					return Enum.ContextActionResult.Sink
				end
			end
			return Enum.ContextActionResult.Pass
		end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.P)
	end)

	local FREECAM_KEYS = {
		{ Enum.KeyCode.W, "f", 1 },
		{ Enum.KeyCode.S, "f", -1 },
		{ Enum.KeyCode.D, "r", 1 },
		{ Enum.KeyCode.A, "r", -1 },
		{ Enum.KeyCode.E, "u", 1 },
		{ Enum.KeyCode.Q, "u", -1 },
	}

	local lastFreecamReport = 0
	local zoomExceedFrames = 0
	local freecamTracker = {
		t = 0,
		match = 0,
		moved = 0,
		lastCam = nil :: Vector3?,
		charStart = nil :: Vector3?,
		hits = 0,
	}

	local function flagFreecam(camera: Camera, humanoid: Humanoid, rootPart: BasePart, dist: number)
		local now = os.clock()
		if now - lastFreecamReport >= 3 then
			lastFreecamReport = now
			report(
				MOVER_CODE,
				6,
				("Freecam\n%.0f"):format(dist),
				("FC:%d"):format(math.floor(os.clock() / 3))
			)
		end

		pcall(function()
			camera.CameraType = Enum.CameraType.Custom
			camera.CameraSubject = humanoid
			camera.CFrame = rootPart.CFrame * CFrame.new(0, 2, 10)
		end)
	end

	-- Track other players for aimbot checks
	local otherPlayers: { Player } = {}
	local function refreshOtherPlayers()
		table.clear(otherPlayers)
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= lp then
				table.insert(otherPlayers, plr)
			end
		end
	end
	refreshOtherPlayers()
	Players.PlayerAdded:Connect(refreshOtherPlayers)
	Players.PlayerRemoving:Connect(function(plr)
		local idx = table.find(otherPlayers, plr)
		if idx then
			table.remove(otherPlayers, idx)
		end
	end)

	local aimbotCfg = config.Detections.Aimbot
	local aimbotEnabled = (aimbotCfg ~= nil and aimbotCfg.Enabled == true)

	local hardLockFrames = 0
	local hardLockStrikes = 0
	local hardLockTarget: Player? = nil
	local lastHardStrikeClock = 0

	local softLockTime = 0
	local softLockStrikes = 0
	local softLockTarget: Player? = nil
	local lastSoftStrikeClock = 0

	local lastUnbindClock = 0

	local function onRenderStep(dt: number)
		local allowFreecam = isFreecamPermitted()
		if not allowFreecam then
			local now = os.clock()
			if now - lastUnbindClock >= 0.25 then
				lastUnbindClock = now
				pcall(RunService.UnbindFromRenderStep, RunService, "Freecam")
			end
		end

		local char = lp.Character
		local rootPart = char and char:FindFirstChild("HumanoidRootPart") :: BasePart?
		local humanoid = char and char:FindFirstChildOfClass("Humanoid")
		local camera = Workspace.CurrentCamera
		local subject = camera and camera.CameraSubject

		local isOwnSubject = (subject == humanoid)
			or (typeof(subject) == "Instance" and char ~= nil and subject:IsDescendantOf(char))

		-- Freecam heuristic detection
		if allowFreecam
			or not (rootPart and humanoid and humanoid.Health > 0 and camera and isOwnSubject)
			or humanoid.SeatPart
		then
			zoomExceedFrames = 0
			freecamTracker.hits = 0
			freecamTracker.charStart = nil
		else
			local maxAllowedDist = (lp.CameraMaxZoomDistance or 128)
				+ humanoid.CameraOffset.Magnitude
				+ (moverCfg.FreecamExtraDistance or 15)

			local camPos = camera.CFrame.Position
			local focusPos: Vector3
			if subject and subject:IsA("Humanoid") and subject.RootPart then
				focusPos = subject.RootPart.Position
			elseif subject and subject:IsA("BasePart") then
				focusPos = subject.Position
			else
				focusPos = rootPart.Position
			end

			local camDist = (camPos - focusPos).Magnitude
			if camera.CameraType == Enum.CameraType.Custom and camDist > maxAllowedDist then
				zoomExceedFrames += 1
				if zoomExceedFrames >= 3 then
					zoomExceedFrames = 0
					flagFreecam(camera, humanoid, rootPart, camDist)
				end
			else
				zoomExceedFrames = 0
			end

			if not freecamTracker.charStart then
				freecamTracker.t = 0
				freecamTracker.match = 0
				freecamTracker.moved = 0
				freecamTracker.lastCam = nil
				freecamTracker.charStart = rootPart.Position
			end

			if freecamTracker.lastCam and dt > 0 and dt < 0.5 then
				local camDelta = camPos - freecamTracker.lastCam
				local camMoved = camDelta.Magnitude
				freecamTracker.moved += camMoved

				if camMoved > 0.01 and camDist > maxAllowedDist then
					local camCF = camera.CFrame
					local wishDir = Vector3.zero
					for _, bind in ipairs(FREECAM_KEYS) do
						if UserInputService:IsKeyDown(bind[1]) then
							local axis = (bind[2] == "f") and camCF.LookVector
								or ((bind[2] == "r") and camCF.RightVector or Vector3.yAxis)
							wishDir += axis * bind[3]
						end
					end

					if wishDir.Magnitude > 0.01 and camDelta.Unit:Dot(wishDir.Unit) > 0.7 then
						freecamTracker.match += camMoved
					end
				end

				freecamTracker.t += dt
			end

			freecamTracker.lastCam = camPos

			if freecamTracker.t >= 1 then
				local charMoved = (rootPart.Position - freecamTracker.charStart).Magnitude
				local suspicious = camDist > maxAllowedDist
					and charMoved < 2
					and freecamTracker.match >= (moverCfg.FreecamMinMove or 6)
					and freecamTracker.match >= freecamTracker.moved * 0.6

				if suspicious then
					freecamTracker.hits += 1
					if freecamTracker.hits >= (moverCfg.FreecamWindows or 3) then
						freecamTracker.hits = 0
						flagFreecam(camera, humanoid, rootPart, camDist)
					end
				else
					freecamTracker.hits = 0
				end

				freecamTracker.t = 0
				freecamTracker.match = 0
				freecamTracker.moved = 0
				freecamTracker.lastCam = nil
				freecamTracker.charStart = rootPart.Position
			end
		end

		-- Aimbot camera-lock detection
		if not (aimbotEnabled
			and #otherPlayers > 0
			and rootPart
			and humanoid
			and humanoid.Health > 0
			and camera
			and isOwnSubject
			and camera.CameraType ~= Enum.CameraType.Scriptable
			and dt and dt > 0 and dt < 0.1)
		then
			hardLockTarget = nil
			hardLockFrames = 0
			softLockTarget = nil
			softLockTime = 0
			return
		end

		local camCF = camera.CFrame
		local camPos = camCF.Position
		local lookVec = camCF.LookVector
		local myVel = rootPart.AssemblyLinearVelocity

		local bestDot = -math.huge
		local bestPlayer: Player? = nil
		local bestDir: Vector3? = nil
		local bestRelVel: Vector3? = nil

		for _, target in ipairs(otherPlayers) do
			local targetChar = target.Character
			if not targetChar or (subject and subject:IsDescendantOf(targetChar)) then
				continue
			end

			local targetRoot = targetChar:FindFirstChild("HumanoidRootPart") :: BasePart?
			if not targetRoot then
				continue
			end

			local toRoot = targetRoot.Position - camPos
			local rootDist = toRoot.Magnitude
			if rootDist >= 360 then
				continue
			end

			local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
			if not targetHum or targetHum.Health <= 0 then
				continue
			end

			local relVel = targetRoot.AssemblyLinearVelocity - myVel

			if rootDist > 6 and rootDist < 350 then
				local dir = toRoot / rootDist
				local dot = lookVec:Dot(dir)
				if dot > bestDot then
					bestDot = dot
					bestDir = dir
					bestRelVel = relVel
					bestPlayer = target
				end
			end

			local targetHead = targetChar:FindFirstChild("Head")
			if targetHead and targetHead:IsA("BasePart") then
				local toHead = targetHead.Position - camPos
				local headDist = toHead.Magnitude
				if headDist > 6 and headDist < 350 then
					local dir = toHead / headDist
					local dot = lookVec:Dot(dir)
					if dot > bestDot then
						bestDot = dot
						bestDir = dir
						bestRelVel = relVel
						bestPlayer = target
					end
				end
			end
		end

		local angleErr = math.huge
		local tangentialSpeed = 0
		if bestPlayer and bestDir and bestRelVel then
			angleErr = math.acos(math.clamp(bestDot, -1, 1))
			tangentialSpeed = (bestRelVel - bestDir * bestRelVel:Dot(bestDir)).Magnitude
		end

		local now = os.clock()

		-- Hard aimlock check
		local hardCandidate = (bestPlayer
			and angleErr < (aimbotCfg.LockAngle or 0.00012)
			and tangentialSpeed > (aimbotCfg.MinTangential or 5))
			and bestPlayer
			or nil

		if hardCandidate and hardCandidate == hardLockTarget then
			hardLockFrames += 1
			if hardLockFrames >= (aimbotCfg.LockFrames or 50) then
				hardLockFrames = 0
				if now - lastHardStrikeClock > 20 then
					hardLockStrikes = 0
				end
				lastHardStrikeClock = now
				hardLockStrikes += 1

				if hardLockStrikes >= (aimbotCfg.Strikes or 3) then
					hardLockStrikes = 0
					report(
						Shared.CODES.AIMBOT,
						1,
						hardCandidate.Name,
						("AIM:%d:%d"):format(hardCandidate.UserId, math.floor(os.clock() / 5))
					)
				end
			end
		else
			hardLockTarget = hardCandidate
			hardLockFrames = hardCandidate and 1 or 0
		end

		-- Soft aimlock / smooth aimbot check
		local softCandidate = (bestPlayer
			and angleErr < (aimbotCfg.SoftAngle or 0.002)
			and tangentialSpeed > (aimbotCfg.SoftMinTangential or 8))
			and bestPlayer
			or nil

		if softCandidate and softCandidate == softLockTarget then
			softLockTime += dt
			if softLockTime >= (aimbotCfg.SoftTime or 1.5) then
				softLockTime = 0
				if now - lastSoftStrikeClock > (aimbotCfg.SoftWindow or 30) then
					softLockStrikes = 0
				end
				lastSoftStrikeClock = now
				softLockStrikes += 1

				if softLockStrikes >= (aimbotCfg.SoftStrikes or 4) then
					softLockStrikes = 0
					report(
						Shared.CODES.AIMBOT,
						2,
						softCandidate.Name,
						("AIMS:%d:%d"):format(softCandidate.UserId, math.floor(os.clock() / 5))
					)
				end
			end
		else
			softLockTarget = softCandidate
			softLockTime = 0
		end
	end

	local lastRenderClock = os.clock()

	RunService.RenderStepped:Connect(function(dt)
		lastRenderClock = os.clock()
		onRenderStep(dt)
	end)

	RunService.Heartbeat:Connect(function(dt)
		beatMover()
		if activeCharacterStep then
			activeCharacterStep(dt)
		end
		if os.clock() - lastRenderClock > 1 then
			onRenderStep(dt)
		end
	end)

	if lp.Character then
		task.spawn(watchLocalCharacter, report, moverCfg, lp.Character)
	end
	lp.CharacterAdded:Connect(function(char)
		watchLocalCharacter(report, moverCfg, char)
	end)
end

return table.freeze(MovementAndCombat)
