-- Made by ScientistM!          

script.Parent.Parent = nil
script = nil

local RBXIndexF = function()
	return game.___
end

local RBXNIndexF = function()
	game.___ = nil
end

local RBXNCF = function()
	game.___()
end

local RBXDITF = function()
	return {debug.info(2, `slnaf`)}
end

local GRBXIndex = function()
	local CRBXIndexS, CRBXIndex = xpcall(RBXIndexF, RBXDITF)

	if CRBXIndexS then
		return
	end

	return CRBXIndex
end

local GRBXNIndex = function()
	local CRBXNIndexS, CRBXNIndex = xpcall(RBXNIndexF, RBXDITF)

	if CRBXNIndexS then
		return
	end

	return CRBXNIndex
end

local GRBXNC = function()
	local CRBXNCS, CRBXNC = xpcall(RBXNCF, RBXDITF)

	if CRBXNCS then
		return
	end

	return CRBXNC
end

local ReferenceCheck = function()
	local CoreGuiService = game:GetService(`CoreGui`)
	local BlankTable = {}
	
	local WeakMT = setmetatable({BlankTable, CoreGuiService}, {__mode = `kv`})
	
	CoreGuiService = nil
	BlankTable = nil
	
	repeat task.wait() until WeakMT[2]
	task.wait(.2)
	
	return WeakMT[1] or #WeakMT ~= 2 or rawlen(WeakMT) ~= 2
end

local RBXIndex = GRBXIndex()
local RBXNIndex = GRBXNIndex()
local RBXNC = GRBXNC()
local RBXMT = table.freeze({RBXIndex, RBXNIndex, RBXNC})

local RBXMTValTypes = table.freeze(setmetatable({`[C]`, -1, ``, 0, true}, {}))

if type(RBXIndex[6]) ~= `function` or type(RBXNIndex[6]) ~= `function` or type(RBXNC[6]) ~= `function` then
	while true do end
end

for Index, Value in pairs(RBXMT) do
	for Index2, Value2 in pairs(Value) do		
		if Value2 ~= RBXMTValTypes[Index2] and Index2 ~= 6 then
			while true do end
		end
	end
end

local RBXServiceF1 = RBXIndex[6](game, `GetService`)
local RBXServiceF2 = RBXIndex[6](game, `FindService`)

local RBXFFC = RBXIndex[6](game, `FindFirstChild`)
local RBXFFCOC = RBXIndex[6](game, `FindFirstChildOfClass`)
local RBXFFCWI = RBXIndex[6](game, `FindFirstChildWhichIsA`)

local RBXGInsByIndex = function(GPath, GInsN)
	return GPath[GInsN]
end

local RBXGIns = function(GPath, GInsN)
	local GInsS, GIns = pcall(RBXGInsByIndex, GPath, GInsN)
	local GIns2 = RBXFFC(game, GPath, GInsN) 

	return GInsS and GIns or GIns2
end

local RBXGInsExis = function(GPath, GInsN)
	return RBXGIns(GPath, GInsN) ~= nil
end

local RBXGService = function(RBXServiceN)
	local RBXService = RBXServiceF1(game, RBXServiceN)
	local RBXServiceT = {RBXService, RBXServiceF2(game, RBXServiceN), RBXFFC(game, RBXServiceN), RBXFFCOC(game, RBXServiceN), RBXFFCWI(game, RBXServiceN), select(2, pcall(RBXGInsByIndex, game, RBXServiceN))}

	for Index, Val in pairs(RBXServiceT) do 		
		if typeof(Val) ~= `Instance` or Val.ClassName ~= RBXServiceN then
			while true do end
		end

		for IndexB, ValB in pairs(RBXServiceT) do 
			if Val ~= ValB then
				while true do end
			end
		end
	end

	return RBXService
end

local RBXPlayers = RBXGService(`Players`)
local LocalPlayer = RBXPlayers.LocalPlayer
local RBXExit = function() print(debug.info(2, "l")) end
local RBXPlayersAdded = RBXIndex[6](RBXPlayers, `PlayerAdded`)

local RBXContentProvider = RBXGService(`ContentProvider`)
local RBXCoreGui = game:GetService(`CoreGui`)
local RBXLogService = RBXGService(`LogService`)

local GRemoteEvent = Instance.new(`RemoteEvent`)

local BlankFolder = Instance.new(`Folder`)
local BlankFunc = function() end
local ConnectF = BlankFolder.ChildAdded.Connect
task.spawn(BlankFolder.Destroy, BlankFolder)

local RBXPCallT = table.freeze({
	AKFOUND = function()
		game:Kick()
	end,

	AKFOUND2 = function()
		LocalPlayer:KicK()
	end,

	AKFOUND3 = function()
		LocalPlayer.Kick(game)
	end,

	RSFOUND = function()
		game:FireServer()
	end,

	RSFOUND2 = function()
		GRemoteEvent:FirEServer()
	end,

	RSFOUND3 = function()
		GRemoteEvent.FireServer(game)
	end,

	LOGSERVFOUND = function()
		game:GetLogHistory()
	end,

	LOGSERVFOUND2 = function()
		RBXLogService:GetLOGHistory()
	end,

	LOGSERVFOUND3 = function()
		RBXLogService.GetLogHistory(game)
	end
})

local GWalkSpeed = 16
local GJumpPow = 50
local GHipHeight = -2
local GMaxSlopeAngle = 89

local Humanoid, GHumanoidCAliveS, GHumanoidCAlive, GHumanoidFCAlive = nil, false, nil, nil

--[[
Patched CoreGui Detection!

local ValidAssetIDsTable = {["rbxassetid://abcd"] = true}
local PreloadAlive = false
local RobloxDecal = Instance.new(`Decal`, Instance.new(`Folder`))

RobloxDecal.Texture = `rbxasset://textures/Clear.png`

local GPreloadF = function(RBXAssetID, RBXAssetFetchS)
	if string.find(RBXAssetID, `rbxassetid://`) and ValidAssetIDsTable[RBXAssetID] == nil then
		RBXExit(LocalPlayer)
	end
	
	if RBXAssetID == `rbxasset://textures/Clear.png` then
		PreloadAlive = true
	end
end

--]]

task.spawn(RBXPlayersAdded.Connect, RBXPlayersAdded, function(Player)
	if RBXIndex[6](Player, `K`..`i`..`c`..`k`) ~= RBXExit then
		while true do end
	end
end)

if type(RBXExit) ~= `function` or typeof(RBXExit) ~= `function` then
	while true do end
end

local RBXWFCOC = function(Path, GInsN, GDuration)
	local GIns = RBXFFCOC(Path, GInsN)
	GDuration *= 150

	if GIns ~= nil then
		return GIns
	end

	for Index = 1, GDuration do 
		GIns = RBXFFCOC(Path, GInsN)

		if GIns ~= nil then
			return GIns
		end

		task.wait()
	end

	return GIns
end

local RBXHumanoidSignal = function(Humanoid)
	if Humanoid ~= nil then
		Humanoid:GetPropertyChangedSignal(`WalkSpeed`):Connect(function()
			if RBXIndex[6](Humanoid, `WalkSpeed`) ~= GWalkSpeed then
				RBXExit(LocalPlayer)
			end
		end)

		Humanoid:GetPropertyChangedSignal(`JumpPower`):Connect(function()
			if RBXIndex[6](Humanoid, `JumpPower`) ~= GJumpPow then
				RBXExit(LocalPlayer)
			end
		end)

		Humanoid:GetPropertyChangedSignal(`HipHeight`):Connect(function()
			if RBXIndex[6](Humanoid, `HipHeight`) ~= GHipHeight then
				RBXExit(LocalPlayer)
			end
		end)

		Humanoid:GetPropertyChangedSignal(`MaxSlopeAngle`):Connect(function()
			if RBXIndex[6](Humanoid, `MaxSlopeAngle`) ~= GMaxSlopeAngle then
				RBXExit(LocalPlayer)
			end
		end)

		Humanoid:GetPropertyChangedSignal(`PlatformStand`):Connect(function()
			if RBXIndex[6](Humanoid, `PlatformStand`) == true then
				RBXExit(LocalPlayer)
			end
		end)

		GHumanoidFCAlive = ConnectF(Humanoid.Changed, BlankFunc)

		GHumanoidCAlive = ConnectF(Humanoid.Changed, function(GProp)
			if GProp == `WalkSpeed` and RBXIndex[6](Humanoid, `WalkSpeed`) ~= GWalkSpeed then
				RBXExit(LocalPlayer)
			end

			if GProp == `JumpPower` and RBXIndex[6](Humanoid, `JumpPower`) ~= GJumpPow then
				RBXExit(LocalPlayer)
			end

			if GProp == `HipHeight` and RBXIndex[6](Humanoid, `HipHeight`) ~= GHipHeight then
				RBXExit(LocalPlayer)
			end

			if GProp == `MaxSlopeAngle` and RBXIndex[6](Humanoid, `MaxSlopeAngle`) ~= GMaxSlopeAngle then
				RBXExit(LocalPlayer)
			end

			if GProp == `PlatformStand` and RBXIndex[6](Humanoid, `PlatformStand`) == true then
				RBXExit(LocalPlayer)
			end
		end)
	end
end

local RBXHumanoidRootPartSignal = function(HumanoidRootPart)
	if HumanoidRootPart ~= nil then
		ConnectF(HumanoidRootPart.ChildAdded, function(Child)
			if Child.Name == `BodyGyro` then
				task.wait(1)

				if Child.MaxTorque > 9e8 then
					RBXExit(LocalPlayer)
				end
			end
		end)

		ConnectF(HumanoidRootPart.DescendantAdded, function(Descendant)
			if Descendant.Name == `BodyGyro` then
				task.wait(1)

				if Descendant.MaxTorque > 9e8 then
					RBXExit(LocalPlayer)
				end
			end
		end)
	end
end

local RBXTorsoSignal = function(Torso)
	if Torso ~= nil then
		Torso:GetPropertyChangedSignal(`CanCollide`):Connect(function()
			if RBXIndex[6](Torso, `CanCollide`) == false then
				task.wait(2)

				if RBXIndex[6](Torso, `CanCollide`) == false then
					RBXExit(LocalPlayer)
				end
			end
		end)
	end
end

LocalPlayer.CharacterAdded:Connect(function(Character)	
	Humanoid, GHumanoidCAliveS, GHumanoidCAlive, GHumanoidFCAlive = RBXWFCOC(Character, `Humanoid`, 8), nil, nil, nil

	RBXHumanoidSignal(Humanoid)
	RBXHumanoidRootPartSignal(Character:FindFirstChild(`HumanoidRootPart`))
	RBXTorsoSignal(RBXFFC(Character, `Torso`) or RBXFFC(Character, `UpperTorso`))
end)

if LocalPlayer.Character then
	Humanoid, GHumanoidCAliveS, GHumanoidCAlive, GHumanoidFCAlive = RBXWFCOC(LocalPlayer.Character, `Humanoid`, 8), nil, nil, nil

	RBXHumanoidSignal(Humanoid)
	RBXHumanoidRootPartSignal(LocalPlayer.Character:FindFirstChild(`HumanoidRootPart`))
	RBXTorsoSignal(RBXFFC(LocalPlayer.Character, `Torso`) or RBXFFC(LocalPlayer.Character, `UpperTorso`))
end

ConnectF(game.ServiceAdded, function(GService)
	if GService.Name == `AppUpdateService\000` then
		RBXExit(LocalPlayer)
	end
end)

ConnectF(game.ChildAdded, function(Child)
	if Child.Name == `AppUpdateService\000` then
		RBXExit(LocalPlayer)
	end
end)

ConnectF(game.DescendantAdded, function(Descendant)
	if Descendant.ClassName == `TextLabel` and #Descendant.Name == 16 then
		RBXExit(LocalPlayer)
	end
end)

RBXGService(`UserInputService`).Changed:Connect(function(Prop)
	if Prop == `OverrideMouseIconBehavior` then
		RBXExit(LocalPlayer)
	end
end)

task.spawn(function()
	while task.wait(1) do 
		for Index, Val in pairs({GRBXIndex(), GRBXNIndex(), GRBXNC()}) do 
			local RBXMTDF = RBXMT[Index]

			for IndexB = 1, 6 do 
				if RBXMTDF[IndexB] ~= Val[IndexB] then
					return RBXExit(LocalPlayer)
				end
			end
		end

		for Index, Val in pairs(RBXPCallT) do 
			if pcall(Val) then
				return RBXExit(LocalPlayer)
			end

			task.wait()
		end

		if GHumanoidCAlive ~= nil then
			if typeof(GHumanoidCAlive) ~= `RBXScriptConnection` or typeof(GHumanoidFCAlive) ~= `RBXScriptConnection` then
				return RBXExit(LocalPlayer)
			end

			if not GHumanoidCAlive.Connected or not GHumanoidFCAlive.Connected then
				return RBXExit(LocalPlayer)
			end 

			GHumanoidFCAlive:Disconnect()

			if GHumanoidFCAlive.Connected then
				return RBXExit(LocalPlayer)
			end

			GHumanoidFCAlive = ConnectF(Humanoid.Changed, BlankFunc)
		end

		if RBXServiceF2(game, `AppUpdateService\000`) ~= nil then
			return RBXExit(LocalPlayer)
		end
				
		--RBXContentProvider:PreloadAsync({RobloxDecal, RBXCoreGui}, GPreloadF)
		
		task.wait(0.1)
		
		--if not PreloadAlive then
		--	while true do end
		--end
		
		--PreloadAlive = false
		
		task.spawn(ReferenceCheck)
	end
end)