-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.e7
(function() -- name: printBanner
	local BannerLines = {
		"  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\149\151     \226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151",
		"\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\150\136\226\150\136\226\149\151 \226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157",
		"\226\149\154\226\149\144\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\150\136\226\150\136\226\149\145  \226\150\136\226\150\136\226\149\145   \226\150\136\226\150\136\226\149\145\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\149\154\226\149\144\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157  \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151  ",
		"  \226\149\154\226\149\144\226\149\144\226\149\144\226\150\136\226\150\136\226\149\151  \226\150\136\226\150\136\226\149\145  \226\150\136\226\150\136\226\149\145   \226\150\136\226\150\136\226\149\145\226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157  \226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157      \226\150\136\226\150\136\226\149\145    \226\150\136\226\150\136\226\149\148\226\149\144\226\149\144\226\149\144\226\149\157  ",
		"\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\148\226\149\144\226\149\157\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151    \226\150\136\226\150\136\226\149\145    \226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\150\136\226\149\151",
		"\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157  \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157  \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157\226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157    \226\149\154\226\149\144\226\149\157    \226\149\154\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\144\226\149\157"
	}
	for LineIndex, LineText in ipairs(BannerLines) do
		BannerLines[LineIndex] = string.gsub(LineText, " ", " \226\128\134")
	end
	print("\n" .. table.concat(BannerLines, "\n") .. "\n\n[+] This game is protected by Sideeye Anti-Cheat\n[+] All systems operational.\n")
end)()

local RootFolder = script.Parent
local ExistingEvent = RootFolder:FindFirstChild("gk2")
local ScanEvent
if ExistingEvent and ExistingEvent.Parent then
	ScanEvent = ExistingEvent
else
	local CreatedEvent = Instance.new("BindableEvent")
	CreatedEvent.Name = "gk2"
	CreatedEvent.Parent = RootFolder
	ScanEvent = CreatedEvent
end

local StatsService = game:GetService("Stats")
local SharedFolder = RootFolder:WaitForChild("Shared", 15)
local ModulesFolder = RootFolder:WaitForChild("Modules", 15)
if not (SharedFolder and ModulesFolder) then
	return
end

local SharedModule = require(SharedFolder:WaitForChild("u5"))
local MainModule = require(ModulesFolder:WaitForChild("m8"))
local EnvModule = require(ModulesFolder:WaitForChild("a6"))
local C3Module = require(ModulesFolder:WaitForChild("c3"))
local B6Module = require(ModulesFolder:WaitForChild("b6"))
local ScanModule = require(ModulesFolder:WaitForChild("l2"))
local K8Module = require(ModulesFolder:WaitForChild("k8"))

K8Module.init({
	SharedModule,
	MainModule,
	EnvModule,
	C3Module,
	B6Module,
	ScanModule,
	K8Module
})

local ClaimFirst = SharedModule.claim(1) or function() end
local ClaimSeventh = SharedModule.claim(7) or function() end

local function report(Arg1, Arg2, Arg3, Arg4) -- name: report
	MainModule.report(Arg1, Arg2, Arg3, Arg4)
end

local LastDoneTimes = {}
local LastActiveTimes = {}
local PendingTokens = {}
local SentTimes = {}
local RandomGen = Random.new()
local ActorConfigured = {}

ScanEvent.Event:Connect(function(StatusCode, ActorId, Token, Detail)
	if StatusCode == SharedModule.DONE then
		local ExpectedToken = PendingTokens[ActorId]
		if ExpectedToken and Token == SharedModule.mix(ExpectedToken, ActorId, SharedModule.SALT.DONE) then
			LastDoneTimes[ActorId] = os.clock()
			if Detail == "nocfg" then
				ActorConfigured[ActorId] = false
			elseif Detail ~= "busy" then
				ActorConfigured[ActorId] = true
				LastActiveTimes[ActorId] = os.clock()
			end
			PendingTokens[ActorId] = nil
			SentTimes[ActorId] = nil
		end
	else
		MainModule.report(StatusCode, ActorId, Token, Detail)
	end
end)

if not MainModule.init() then
	return
end

local Config = MainModule.config(60)
if not Config or Config.Enabled == false then
	return
end

local Detections = Config.Detections
MainModule.Trap.configure(Config)
EnvModule.watch(report, Config)
C3Module.start(report, Config, MainModule)
ScanModule.start(report, Config, MainModule)
B6Module.start(report, Config, MainModule)

task.spawn(function()
	local ThreadGuardCfg = Detections.ThreadGuard
	local StaleAfter = ThreadGuardCfg and ThreadGuardCfg.StaleAfter or 45
	while true do
		local HeartbeatFn = MainModule.heartbeat
		local MaskFn = SharedModule.staleMask
		pcall(HeartbeatFn, MaskFn(StaleAfter))
		task.wait(Config.HeartbeatInterval or 5)
	end
end)

local Actors = {}
local ActorsFolder = RootFolder:WaitForChild("Actors", 10)
if ActorsFolder then
	for _, Child in ipairs(ActorsFolder:GetChildren()) do
		if not Child:IsA("Actor") then
			continue
		end
		Actors[#Actors + 1] = Child
	end
end

table.sort(Actors, function(ActorA, ActorB)
	return ActorA.Name < ActorB.Name
end)

local ActorScripts = {}
for Index, ActorInst in ipairs(Actors) do
	ActorScripts[Index] = ActorInst:FindFirstChildWhichIsA("BaseScript")
end

local function runScan(ScanMode, Label, OutReports) -- name: runScan
	if ScanMode == 1 then
		ScanModule.scanGui(OutReports, Config)
		ScanModule.scanCache(OutReports, Config)
		return
	elseif ScanMode == 2 then
		ScanModule.unified(ScanModule.playerGuiRoots(), OutReports, Config, Label)
	elseif ScanMode == 3 then
		ScanModule.unified(ScanModule.deepRoots(), OutReports, Config, Label)
	end
end

local FallbackRunning = {}

local function sendScan(ActorIndex, Label) -- name: sendScan
	local TargetActor = Actors[ActorIndex]
	if not TargetActor then
		return false
	end
	PendingTokens[ActorIndex] = RandomGen:NextInteger(1, 2147483646)
	SentTimes[ActorIndex] = os.clock()
	local SendFn = TargetActor.SendMessage
	local MessageName = "scan"
	local TokenValue = PendingTokens[ActorIndex]
	local ConfigPayload
	if ActorConfigured[ActorIndex] then
		ConfigPayload = nil
	else
		ConfigPayload = Config or nil
	end
	return pcall(SendFn, TargetActor, MessageName, ActorIndex, Label, TokenValue, ConfigPayload)
end

local function deepScan(ReasonLabel) -- name: deepScan
	if PendingTokens[3] then
		return
	end
	if Actors[3] then
		local DeepActor = Actors[3]
		local DeepIndex = 3
		local function IsActorBroken()
			local ActorScript = ActorScripts[DeepIndex]
			return (DeepActor.Parent ~= ActorsFolder or ActorsFolder.Parent ~= RootFolder) and true
				or (not ActorScript or (ActorScript.Parent ~= DeepActor and true or not ActorScript.Enabled))
		end
		local CheckOk, IsBroken = pcall(IsActorBroken)
		if CheckOk and not IsBroken and sendScan(3, ReasonLabel) then
			return
		end
	end
	PendingTokens[3] = nil
	if FallbackRunning[3] then
		return
	end
	FallbackRunning[3] = true
	local FallbackMode = 3
	task.spawn(function()
		local Collected = {}
		local ScanFn = runScan
		local ModeValue = FallbackMode
		local TagValue = ReasonLabel or "PreloadAsync_UnifiedScan[Fallback]"
		pcall(ScanFn, ModeValue, TagValue, Collected)
		for _, Entry in ipairs(Collected) do
			local Rep1 = Entry[1]
			local Rep2 = Entry[2]
			local Rep3 = Entry[3]
			local Rep4 = Entry[4]
			MainModule.report(Rep1, Rep2, Rep3, Rep4)
		end
		FallbackRunning[FallbackMode] = false
	end)
end

task.spawn(function()
	local EnvScanCfg = Detections.EnvironmentScan
	if EnvScanCfg and EnvScanCfg.Enabled then
		while true do
			local Collected = {}
			local ScanFn = EnvModule.scan
			local ActiveConfig = Config
			pcall(ScanFn, Collected, ActiveConfig)
			for _, Entry in ipairs(Collected) do
				local Rep1 = Entry[1]
				local Rep2 = Entry[2]
				local Rep3 = Entry[3]
				local Rep4 = Entry[4]
				MainModule.report(Rep1, Rep2, Rep3, Rep4)
			end
			task.wait(Config.ScanInterval or 6)
		end
	else
		return
	end
end)

local MemorySpikeCfg = Detections.MemorySpike
local SaveInstanceCfg = Detections.SaveInstance
local AltTabWatchEnabled = SaveInstanceCfg
	and (SaveInstanceCfg.AltTabEnabled == true or SaveInstanceCfg.AltTabEnabled == nil and SaveInstanceCfg.Enabled)
	and (SaveInstanceCfg.AltTabPunish ~= false and SaveInstanceCfg.AltTabInstanceDelta)
if AltTabWatchEnabled then
	AltTabWatchEnabled = SaveInstanceCfg.AltTabInstanceDelta > 0
end

if MemorySpikeCfg and MemorySpikeCfg.Enabled or AltTabWatchEnabled then
	task.spawn(function()
		local function ReadInstanceCount()
			return StatsService.InstanceCount
		end
		local CountOk, BaselineInstances = pcall(ReadInstanceCount)
		if not CountOk then
			return
		end
		local function ReadMemoryMb()
			return StatsService:GetTotalMemoryUsageMb()
		end
		local MemOk, BaselineMemory = pcall(ReadMemoryMb)
		local LastDeepScanClock = 0
		local AltTabStrikeCount = 0
		local StartClock = os.clock()
		local IsWindowFocused = true
		local LastFocusChangeClock = os.clock()

		if AltTabWatchEnabled then
			local GetServiceFn = game.GetService
			local ServiceOk, UserInputSvc = pcall(GetServiceFn, game, "UserInputService")
			if ServiceOk and UserInputSvc then
				pcall(function()
					UserInputSvc.WindowFocused:Connect(function()
						IsWindowFocused = true
						LastFocusChangeClock = os.clock()
					end)
					UserInputSvc.WindowFocusReleased:Connect(function()
						IsWindowFocused = false
						LastFocusChangeClock = os.clock()
					end)
				end)
			end
		end

		local SampleInterval = MemorySpikeCfg and MemorySpikeCfg.SampleInterval
		if not SampleInterval then
			SampleInterval = 1
		end

		while true do
			task.wait(SampleInterval)
			ClaimSeventh()
			local function ReadNextInstanceCount()
				return StatsService.InstanceCount
			end
			local NextCountOk, CurrentInstances = pcall(ReadNextInstanceCount)
			if NextCountOk then
				local InstanceDelta = CurrentInstances - BaselineInstances
				if AltTabWatchEnabled and (not IsWindowFocused and os.clock() - LastFocusChangeClock > (SaveInstanceCfg.FocusGrace or 2)) then
					if SaveInstanceCfg.AltTabInstanceDelta * 2.5 <= InstanceDelta then
						local SpikeCode = SharedModule.CODES.SPIKE
						local ClampedDelta = math.min(InstanceDelta, 9999999)
						local DeltaStr = tostring(ClampedDelta)
						MainModule.report(SpikeCode, 3, DeltaStr, "ALTTAB")
					elseif SaveInstanceCfg.AltTabInstanceDelta <= InstanceDelta then
						AltTabStrikeCount = AltTabStrikeCount + 1
						if AltTabStrikeCount >= 3 then
							local SpikeCode = SharedModule.CODES.SPIKE
							local ClampedDelta = math.min(InstanceDelta, 9999999)
							local DeltaStr = tostring(ClampedDelta)
							MainModule.report(SpikeCode, 3, DeltaStr, "ALTTAB")
							AltTabStrikeCount = 0
						end
					else
						local Decremented = AltTabStrikeCount - 1
						AltTabStrikeCount = math.max(0, Decremented)
					end
				elseif SaveInstanceCfg and (SaveInstanceCfg.Enabled and (SaveInstanceCfg.AltTabInstanceDelta or 1500) * 1.5 <= InstanceDelta) then
					local SpikeCode = SharedModule.CODES.SPIKE
					local ClampedDelta = math.min(InstanceDelta, 9999999)
					local DeltaStr = tostring(ClampedDelta)
					MainModule.report(SpikeCode, 4, DeltaStr, "SAVEDUMP")
				else
					AltTabStrikeCount = 0
				end

				if MemorySpikeCfg and (MemorySpikeCfg.Enabled and MemorySpikeCfg.InstanceSpikeDelta <= InstanceDelta) then
					if MemorySpikeCfg.ReportInstanceSpike then
						local SpikeCode = SharedModule.CODES.SPIKE
						MainModule.report(SpikeCode, 1, nil, nil)
					end
					if os.clock() - LastDeepScanClock >= MemorySpikeCfg.DeepScanCooldown
						and (game:IsLoaded() and os.clock() - StartClock >= (MemorySpikeCfg.WarmupSeconds or 20)) then
						LastDeepScanClock = os.clock()
						deepScan(("PreloadAsync_UnifiedScan[InstanceSpike_Delta_%d]"):format(InstanceDelta))
					end
				end
			else
				CurrentInstances = BaselineInstances
			end

			local NextMemory
			if MemOk and (MemorySpikeCfg and MemorySpikeCfg.Enabled) then
				local function ReadNextMemoryMb()
					return StatsService:GetTotalMemoryUsageMb()
				end
				local NextMemOk
				NextMemOk, NextMemory = pcall(ReadNextMemoryMb)
				if NextMemOk then
					if NextMemory - BaselineMemory >= MemorySpikeCfg.MemorySpikeMB and MemorySpikeCfg.ReportMemorySpike then
						local SpikeCode = SharedModule.CODES.SPIKE
						MainModule.report(SpikeCode, 2, nil, nil)
					end
				else
					NextMemory = BaselineMemory
				end
			else
				NextMemory = BaselineMemory
			end

			BaselineMemory = NextMemory
			BaselineInstances = CurrentInstances
		end
	end)
else
	task.spawn(function()
		while true do
			ClaimSeventh()
			task.wait(5)
		end
	end)
end

task.wait(Config.StartupDelay or 3)

local GuardCfg = Detections.ThreadGuard
local ActorTimeout = GuardCfg and (GuardCfg.ActorTimeout or 90) or 90
local ScanWindow = math.max((Config.ScanInterval or 6) * 4, 8)
local LoopStartClock = os.clock()
local PrimaryActorIndices = { 1, 2 }

while true do
	ClaimFirst()
	local K8ScanFn = K8Module.scan
	pcall(K8ScanFn, report)
	local NowClock = os.clock()

	for ActorIdx, ActorInst in ipairs(Actors) do
		if PendingTokens[ActorIdx] and ActorTimeout < NowClock - (SentTimes[ActorIdx] or LoopStartClock) then
			PendingTokens[ActorIdx] = nil
			SentTimes[ActorIdx] = nil
		end
		if not (GuardCfg and GuardCfg.Enabled) then
			continue
		end
		local GuardOk, GuardFailed = pcall(function()
			local ActorScript = ActorScripts[ActorIdx]
			return (ActorInst.Parent ~= ActorsFolder or ActorsFolder.Parent ~= RootFolder) and true
				or (not ActorScript or (ActorScript.Parent ~= ActorInst and true or not ActorScript.Enabled))
		end)
		if GuardOk and not GuardFailed then
			continue
		end
		local GuardCode = SharedModule.CODES.GUARD
		local GuardSlot = 800 + ActorIdx
		MainModule.report(GuardCode, GuardSlot, nil, nil)
	end

	for _, TargetIdx in ipairs(PrimaryActorIndices) do
		local TargetActor = Actors[TargetIdx]
		local ShouldFallback = TargetActor ~= nil
		if TargetActor and not PendingTokens[TargetIdx] then
			ShouldFallback = sendScan(TargetIdx, "PreloadAsync_UnifiedScan[PlayerGui]")
		end
		if ShouldFallback then
			if TargetActor then
				local HealthyOk, IsUnhealthy = pcall(function()
					local ActorScript = ActorScripts[TargetIdx]
					return (TargetActor.Parent ~= ActorsFolder or ActorsFolder.Parent ~= RootFolder) and true
						or (not ActorScript or (ActorScript.Parent ~= TargetActor and true or not ActorScript.Enabled))
				end)
				if HealthyOk and not IsUnhealthy then
					if ActorTimeout >= NowClock - (LastDoneTimes[TargetIdx] or LoopStartClock)
						and ScanWindow >= NowClock - (LastActiveTimes[TargetIdx] or LoopStartClock) then
						continue
					end
				end
			elseif ActorTimeout >= NowClock - (LastDoneTimes[TargetIdx] or LoopStartClock)
				and ScanWindow >= NowClock - (LastActiveTimes[TargetIdx] or LoopStartClock) then
				continue
			end
		end
		if FallbackRunning[TargetIdx] then
			continue
		end
		FallbackRunning[TargetIdx] = true
		local FallbackLabel = nil
		task.spawn(function()
			local Collected = {}
			local ScanFn = runScan
			local ModeIdx = TargetIdx
			local Tag = FallbackLabel or "PreloadAsync_UnifiedScan[Fallback]"
			pcall(ScanFn, ModeIdx, Tag, Collected)
			for _, Entry in ipairs(Collected) do
				local Rep1 = Entry[1]
				local Rep2 = Entry[2]
				local Rep3 = Entry[3]
				local Rep4 = Entry[4]
				MainModule.report(Rep1, Rep2, Rep3, Rep4)
			end
			FallbackRunning[TargetIdx] = false
		end)
	end

	task.wait(Config.ScanInterval or 6)
end