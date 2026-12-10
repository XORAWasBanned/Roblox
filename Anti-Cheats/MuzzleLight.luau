local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LogService = game:GetService("LogService")
local ScriptContext = game:GetService("ScriptContext")
local RunService = game:GetService("RunService")
local IsStudio = RunService:IsStudio()
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local NetworkCache = nil
local TelemetryAtBoot = nil
local ExecutorMarkers = {
	"loadstring",
	"Script ''",
	"docs.sirius.menu",
	"AddDraggableLabel",
	"EXUNYS_ESP",
	"Rayfield",
	"Orion Library",
	"githubusercontent",
	"silent aim",
	"FPS Booster",
	"Hub]",
	"discord.gg",
	"[CanHub]",
	"ESPHolder",
	"[string \",
	"Script 'LocalScript",
	"Luraph Script",
	"Script successfully activated",
	"Universal aim:",
	"vape/games/",
	"silly remote",
	"arceusx",
	"execution in progress",
	"autoexecute",
	"[sportsclub]"
}
local ContainerPathMarkers = {
	"Players.",
	"ReplicatedStorage.",
	"ReplicatedFirst.",
	"StarterPlayer.",
	"StarterGui.",
	"Workspace.",
	"Chat.",
	"CoreGui",
	"CorePackages",
	"CoreScript"
}
local DecoyScriptNames = {
	"Feedback.HitPause",
	"Feedback.CamShake",
	"Feedback.DustFx",
	"Movement.FootIK",
	"Weapons.ShellPool",
	"Viewmodel.SwayCache",
	"UI.PingMeter",
	"Lobby.EmoteSync"
}
local ReportCount = 0
local SeenLogKeys = {}
local ReportState = {
	Beat = false,
	Codes = nil,
	Lines = nil,
	Turn = 0,
	Soft = nil,
	Codes = {},
	Lines = {},
	Soft = {
		[110] = true,
		[111] = true,
		[112] = true,
		[113] = true,
		[114] = true,
		[115] = true,
		[116] = true,
		[117] = true,
		[118] = true,
		[120] = true,
		[121] = true,
		[122] = true,
		[126] = true,
		[128] = true,
		[133] = true,
		[135] = true,
		[136] = true
	}
}
local WarnedKeys = {}
local ErrorTextReports = 0
local LogHistoryCursor = 0
local StartTimeAtBoot = nil
local ModuleScanDone = false
local PendingReports = {}
local SeenErrorTexts = {}
local LastSweepTime = 0
local LastCycleValue = -1
local LastTelemetryTimeAtBoot = nil
local SweepCount = 0
local function GetNetwork()
	if not NetworkCache then
		NetworkCache = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Network"))
	end
	return NetworkCache
end
local function SendReportToServer(Message, Trace)
	local function Run()
		if not NetworkCache then
			NetworkCache = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Network"))
		end
		local Funnel = NetworkCache.Funnel
		local List = {
			a = Message,
			b = Trace
		}
		Funnel:FireServer("hint", List)
	end
	pcall(Run)
	local function Run2()
		if not NetworkCache then
			NetworkCache = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Network"))
		end
		local Offer = NetworkCache.Offer
		local Value = Trace
		if Value == nil then
			Value = ""
		end
		Offer:FireServer("seen", Message, Value, "g")
	end
	pcall(Run2)
end
local function FlushPendingReports()
	if #PendingReports == 0 then
		return
	else
		local Flag = not TelemetryAtBoot
		if not Flag or StartTimeAtBoot and os.clock() - StartTimeAtBoot > 20 then
			if not Flag then
				if LastTelemetryTimeAtBoot == nil then
					Flag = false
				else
					Flag = os.clock() - LastTelemetryTimeAtBoot > 24
				end
			end
			local PendingReportsRef = PendingReports
			PendingReports = {}
			for Index = 1, #PendingReportsRef do
				local Value = PendingReportsRef[Index]
				if Flag then
					local Value2 = Value[1]
					local Value3 = Value[2]
					local function Run()
						local List = {
							msg = nil,
							n = 1,
							warn = true,
							msg = Value2,
							trace = Value3
						}
						if not NetworkCache then
							NetworkCache = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Network"))
						end
						NetworkCache.Telemetry:FireServer("error", List)
					end
					pcall(Run)
				else
					TelemetryAtBoot.push(Value[1], Value[2], Value[3])
				end
				if not Value[4] then
					continue
				end
				SendReportToServer(Value[1], Value[2])
			end
		end
	end
end
local function QueueReport(Message, Trace, Key, IsDetection)
	if ReportCount < 16 then
		ReportCount = ReportCount + 1
		local Text
		if Trace and Trace ~= "" then
			Text = string.sub(Trace, 1, 600)
		else
			Text = nil
		end
		PendingReports[#PendingReports + 1] = {
			string.sub(Message, 1, 300),
			Text,
			Key,
			IsDetection
		}
		if not IsDetection then
			local Lines = ReportState.Lines
			Lines[#Lines + 1] = string.sub(Message, 1, 200)
			if #Lines > 6 then
				table.remove(Lines, 1)
			end
		end
		local FlushPendingReportsFn = FlushPendingReports
		pcall(FlushPendingReportsFn)
	end
end
local function LooksObfuscatedName(Name)
	if #Name ~= 25 then
		return false
	end
	local _, UpperCount = string.gsub(Name, "%u", "")
	if UpperCount < 5 or UpperCount > 20 then
		return false
	end
	local _, PairCount = string.gsub(Name, "%u%u", "")
	return PairCount >= 2 and true or UpperCount >= 9
end
local ObfuscatedTracePatterns = {
	"%f[%w_%.'](%a+):%d",
	"%f[%w_%.'](%a+), line %d",
	"Script '(%a+)', Line %d",
	"on line %d+ in (%a+)"
}
local function HasObfuscatedTrace(Text)
	if #Text < 27 then
		return false
	end
	for Index = 1, #ObfuscatedTracePatterns do
		for Part2 in string.gmatch(Text, ObfuscatedTracePatterns[Index]) do
			if not LooksObfuscatedName(Part2) then
				continue
			end
			return true
		end
	end
	return (string.find(Text, "CoreGui%.%d+%.") ~= nil or string.find(Text, "%f[%w_%.']LocalScript, line %d") ~= nil) and true or string.find(Text, "%f[%w_%.']LocalScript:%d+: ") ~= nil
end
local function IsExecutorTrace(Text)
	return string.find(Text, "^:%d+: ") ~= nil and true or (string.find(Text, "callback: :%d+: ") ~= nil and true or (string.find(Text, "^%[Roblox%]%[[^%]]*%] :%d+: ") ~= nil and true or HasObfuscatedTrace(Text)))
end
local function InspectMessage(Message, Trace)
	if ReportCount >= 16 or type(Message) ~= "string" then
		return false
	end
	local Value
	if type(Trace) == "string" then
		Value = Message .. "\10" .. Trace
	else
		Value = Message
	end
	local Value2 = IsExecutorTrace(Value)
	if not Value2 then
		for Index = 1, #ExecutorMarkers do
			if not string.find(Value, ExecutorMarkers[Index], 1, true) then
				continue
			end
			Value2 = true
		end
	end
	if not Value2 then
		return false
	end
	local Text = string.sub(Value, 1, 200)
	if not SeenLogKeys[Text] then
		SeenLogKeys[Text] = true
		QueueReport(Message, Trace, "l" .. string.sub(Value, 1, 120))
	end
	return true
end
local ScrambleKey = "FootIK"
local function ScrambleText(Text)
	local Count = #ScrambleKey
	local List = {}
	for Index = 1, #Text do
		local Value = string.byte(Text, Index)
		local Flag = (Value < 32 or Value > 126) and 63 or Value
		local Count2 = #List + 1
		local Value2 = Flag - 32
		local ScrambleKeyRef = ScrambleKey
		local Value3 = (Index - 1) % Count + 1
		local Value4 = (Value2 + string.byte(ScrambleKeyRef, Value3) + Index) % 95 + 32
		List[Count2] = string.char(Value4)
	end
	return "~#" .. table.concat(List)
end
local function DescribeValue(Value)
	local function Run()
		local Value2 = Value
		if typeof(Value2) == "Instance" then
			return Value:GetFullName()
		end
		local Value3 = Value
		return tostring(Value3)
	end
	local Ok, Result = pcall(Run)
	if Ok and type(Result) == "string" then
		return string.sub(Result, 1, 60)
	else
		return "?"
	end
end
local function FormatLocation(Source, Line)
	if Source == nil then
		return "?"
	end
	if Source == "[C]" then
		return "a C function"
	end
	if Source == "" then
		Source = "code with no script name"
	end
	local Text = tostring(Source)
	local Text2 = string.sub(Text, 1, 70)
	if type(Line) == "number" and Line > 0 then
		Text2 = Text2 .. ":" .. tostring(Line)
	end
	return Text2
end
local function DescribeFunctionSource(Callback)
	if type(Callback) == "function" then
		local DebugInfo = debug.info
		local Text = "sl"
		local Ok, Result, Extra = pcall(DebugInfo, Callback, Text)
		if Ok then
			return FormatLocation(Result, Extra)
		else
			return "?"
		end
	else
		return "a " .. type(Callback)
	end
end
local function ReportDetection(Code, Detail)
	if ReportState[Code] then
		return
	else
		ReportState[Code] = true
		if not (ReportState.Beat or ReportState.Soft[Code]) then
			ReportState.Beat = Code
		end
		ReportState.Codes[#ReportState.Codes + 1] = Code
		if (type(Detail) ~= "string" or Detail == "") and IsStudio then
			Detail = "Studio test (FramePacingTest)"
		end
		local Value = nil
		local Value2
		if type(Detail) == "string" and Detail ~= "" then
			local ScrambleTextFn = ScrambleText
			local Text = string.sub(Detail, 1, 250)
			local Ok
			Ok, Value2 = pcall(ScrambleTextFn, Text)
			if not Ok then
				Value2 = Value
			end
		else
			Value2 = Value
		end
		local Value3 = ("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(Code) .. ": missing argument #1"
		local Text2 = "h" .. tostring(Code)
		if ReportCount < 16 then
			ReportCount = ReportCount + 1
			local Text3
			if Value2 and Value2 ~= "" then
				Text3 = string.sub(Value2, 1, 600)
			else
				Text3 = nil
			end
			PendingReports[#PendingReports + 1] = {
				string.sub(Value3, 1, 300),
				Text3,
				Text2,
				true
			}
			local FlushPendingReportsFn = FlushPendingReports
			pcall(FlushPendingReportsFn)
		end
	end
end
local function ReportWarning(Code, Extra, Key)
	local Value = Key or Code
	if not WarnedKeys[Value] then
		WarnedKeys[Value] = true
		local Value2 = ("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(Code) .. ": bad argument #2"
		if Extra then
			Value2 = Value2 .. " (" .. Extra .. ")"
		end
		QueueReport(Value2, nil, "w" .. tostring(Value))
	end
end
local ProbePart = nil
local ProbeRayParams = nil
local RawRaycast = workspace.Raycast
local RaycastHookHits = 0
local LastRayNote = "?"
local function RunProbeRaycast(Origin, UseRaw)
	local RayStart = Origin + Vector3.new(0, 300, 0)
	ProbePart.CFrame = CFrame.new(RayStart)
	ProbePart.Parent = workspace
	local Ok, RayResult
	if UseRaw then
		local RawRaycastRef = RawRaycast
		local Value = workspace
		local ProbeRayParamsRef = ProbeRayParams
		Ok, RayResult = pcall(RawRaycastRef, Value, Origin, Vector3.new(0, 360, 0), ProbeRayParamsRef)
	else
		local function Run()
			return workspace:Raycast(Origin, Vector3.new(0, 360, 0), ProbeRayParams)
		end
		Ok, RayResult = pcall(Run)
	end
	local ProbeIntact
	if ProbePart.Parent == workspace then
		ProbeIntact = (ProbePart.Position - RayStart).Magnitude < 0.01
	else
		ProbeIntact = false
	end
	ProbePart.Parent = nil
	if not (Ok and ProbeIntact) then
		return nil
	end
	local HitProbe
	if RayResult == nil or RayResult.Instance ~= ProbePart then
		HitProbe = false
	else
		HitProbe = (RayResult.Position - RayStart).Magnitude < 6
	end
	if not (UseRaw or HitProbe) then
		local function Run2()
			if RayResult == nil then
				return "hit nothing"
			end
			local Text = "the part"
			if RayResult.Instance ~= ProbePart then
				Text = DescribeValue(RayResult.Instance)
			end
			local Text2 = "hit "
			local Text3 = ", "
			local Value2 = (RayResult.Position - RayStart).Magnitude + 0.5
			local Number = math.floor(Value2)
			return Text2 .. Text .. Text3 .. tostring(Number) .. " studs from where the part was"
		end
		local Ok2, Result = pcall(Run2)
		if not Ok2 or type(Result) ~= "string" then
			Result = "gave a strange result"
		end
		LastRayNote = Result
	end
	return HitProbe
end
local function CheckRaycastHook()
	local CurrentCamera = workspace.CurrentCamera
	if CurrentCamera then
		local Position = CurrentCamera.CFrame.Position
		if Position.X == Position.X and (Position.Y == Position.Y and (Position.Z == Position.Z and Position.Magnitude <= 100000)) then
			if not ProbePart then
				ProbePart = Instance.new("Part")
				ProbePart.Name = "Pace"
				ProbePart.Anchored = true
				ProbePart.CanCollide = false
				ProbePart.CanTouch = false
				ProbePart.CastShadow = false
				ProbePart.CanQuery = true
				ProbePart.Transparency = 1
				ProbePart.Size = Vector3.new(8, 8, 8)
				ProbeRayParams = RaycastParams.new()
				ProbeRayParams.FilterType = Enum.RaycastFilterType.Include
				ProbeRayParams.FilterDescendantsInstances = { ProbePart }
			end
			if RunProbeRaycast(Position, false) == false then
				local Value = Position + Vector3.new(0, 300, 0)
				ProbePart.CFrame = CFrame.new(Value)
				ProbePart.Parent = workspace
				local RawRaycastRef = RawRaycast
				local Value2 = workspace
				local ProbeRayParamsRef = ProbeRayParams
				local Ok, Result = pcall(RawRaycastRef, Value2, Position, Vector3.new(0, 360, 0), ProbeRayParamsRef)
				local Flag
				if ProbePart.Parent == workspace then
					Flag = (ProbePart.Position - Value).Magnitude < 0.01
				else
					Flag = false
				end
				ProbePart.Parent = nil
				local Flag2
				if Ok and Flag then
					if Result == nil or Result.Instance ~= ProbePart then
						Flag2 = false
					else
						Flag2 = (Result.Position - Value).Magnitude < 6
					end
				else
					Flag2 = nil
				end
				if Flag2 == true then
					return "hook"
				elseif Flag2 == false then
					return "both"
				else
					return false
				end
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end
local ProbeTargetNames = { "the Player", "Workspace", "the guard's own script" }
local function CheckNamecallHooks()
	local Text = "Pace_"
	local Random2 = math.random
	local ProbeName = Text .. tostring(Random2(10000000, 99999999))
	local Targets = { LocalPlayer, workspace, script }
	for Index = 1, #Targets do
		local Target = Targets[Index]
		local function Run()
			return select("#", Target:GetAttribute(ProbeName))
		end
		local Ok, Result = pcall(Run)
		local function Run2()
			local List = { Target:FindFirstChild(ProbeName) }
			return select("#", Target:FindFirstChild(ProbeName)), List[1]
		end
		local Ok2, Result2, Extra = pcall(Run2)
		local function Run3()
			return Target:IsA("Instance")
		end
		local Ok3, Result3 = pcall(Run3)
		if IsStudio and LocalPlayer:GetAttribute("FramePacingTest") == true then
			Ok = true
			Result = 0
		end
		local Value = nil
		local Value2 = nil
		if Ok and Result ~= 1 then
			Value = Index + 40
			Value2 = "GetAttribute of a name that isn't there, on " .. ProbeTargetNames[Index] .. ", gave " .. tostring(Result) .. " values instead of exactly one nil"
		elseif Ok2 and (Result2 ~= 1 or Extra ~= nil) then
			Value = Index + 50
			Value2 = "FindFirstChild of a name that isn't there, on " .. ProbeTargetNames[Index] .. ", gave " .. tostring(Result2) .. " values (first: " .. DescribeValue(Extra) .. ") instead of exactly one nil"
		elseif Ok3 and Result3 ~= true then
			Value = Index + 60
			Value2 = "IsA(\"Instance\") on " .. ProbeTargetNames[Index] .. " gave " .. DescribeValue(Result3) .. " instead of true"
		end
		if not Value then
			continue
		end
		ReportDetection(Value, Value2 .. " (a __namecall hook answering instead of Roblox)")
		return
	end
	local Folder = Instance.new("Folder")
	local Kick = LocalPlayer.Kick
	local Text2 = ""
	if pcall(Kick, Folder, Text2) then
		ReportDetection(71, "Player.Kick, called on a Folder, didn't error: Kick was replaced (anti-kick); it is now " .. DescribeFunctionSource(LocalPlayer.Kick))
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 71
		else
			IsTestCase = false
		end
		if IsTestCase then
			ReportDetection(71, "Player.Kick, called on a Folder, didn't error: Kick was replaced (anti-kick); it is now " .. DescribeFunctionSource(LocalPlayer.Kick))
		end
	end
	local function Run4()
		return Folder:Kick("")
	end
	local Value3, RaycastHookHitsRef, IsTestCase2
	if pcall(Run4) then
		ReportDetection(72, "Folder:Kick() didn't error, so a __namecall hook lets every :Kick call through without kicking (anti-kick)")
		Value3 = CheckRaycastHook()
		if Value3 == "hook" then
			RaycastHookHits = RaycastHookHits + 1
		elseif Value3 == "both" then
			ReportWarning(90, "ray missed both ways")
		end
		if RaycastHookHits >= 2 then
			RaycastHookHitsRef = RaycastHookHits
			ReportDetection(81, "a ray from the camera straight up at the guard's own invisible part (the only thing it may hit) missed it as workspace:Raycast(...), the call silent aims hook, but hit it as a plain call, on " .. tostring(RaycastHookHitsRef) .. " checks; the bent ray " .. LastRayNote)
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 90
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportWarning(90, "test")
			end
			return
		end
	else
		local IsTestCase3
		if IsStudio then
			IsTestCase3 = LocalPlayer:GetAttribute("FramePacingTest") == 72
		else
			IsTestCase3 = false
		end
		if IsTestCase3 then
			ReportDetection(72, "Folder:Kick() didn't error, so a __namecall hook lets every :Kick call through without kicking (anti-kick)")
			Value3 = CheckRaycastHook()
			if Value3 == "hook" then
				RaycastHookHits = RaycastHookHits + 1
			elseif Value3 == "both" then
				ReportWarning(90, "ray missed both ways")
			end
			if RaycastHookHits >= 2 then
				RaycastHookHitsRef = RaycastHookHits
				ReportDetection(81, "a ray from the camera straight up at the guard's own invisible part (the only thing it may hit) missed it as workspace:Raycast(...), the call silent aims hook, but hit it as a plain call, on " .. tostring(RaycastHookHitsRef) .. " checks; the bent ray " .. LastRayNote)
				if IsStudio then
					IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 90
				else
					IsTestCase2 = false
				end
				if IsTestCase2 then
					ReportWarning(90, "test")
				end
				return
			end
		else
			Value3 = CheckRaycastHook()
			if Value3 == "hook" then
				RaycastHookHits = RaycastHookHits + 1
			elseif Value3 == "both" then
				ReportWarning(90, "ray missed both ways")
			end
			if RaycastHookHits >= 2 then
				RaycastHookHitsRef = RaycastHookHits
				ReportDetection(81, "a ray from the camera straight up at the guard's own invisible part (the only thing it may hit) missed it as workspace:Raycast(...), the call silent aims hook, but hit it as a plain call, on " .. tostring(RaycastHookHitsRef) .. " checks; the bent ray " .. LastRayNote)
				if IsStudio then
					IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 90
				else
					IsTestCase2 = false
				end
				if IsTestCase2 then
					ReportWarning(90, "test")
				end
				return
			end
		end
	end
	local IsTestCase4
	if IsStudio then
		IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 81
	else
		IsTestCase4 = false
	end
	if IsTestCase4 then
		RaycastHookHitsRef = RaycastHookHits
		ReportDetection(81, "a ray from the camera straight up at the guard's own invisible part (the only thing it may hit) missed it as workspace:Raycast(...), the call silent aims hook, but hit it as a plain call, on " .. tostring(RaycastHookHitsRef) .. " checks; the bent ray " .. LastRayNote)
		if IsStudio then
			IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 90
		else
			IsTestCase2 = false
		end
		if IsTestCase2 then
			ReportWarning(90, "test")
		end
	else
		if IsStudio then
			IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 90
		else
			IsTestCase2 = false
		end
		if IsTestCase2 then
			ReportWarning(90, "test")
		end
	end
end
local HiddenTables = {}
local function RegisterHiddenTable(Entries, Label)
	local List = {}
	local List2 = {}
	for Index = 1, #Entries do
		List[Entries[Index][1]] = Entries[Index][2]
		List2[Entries[Index][1]] = Entries[Index][2]
	end
	HiddenTables[#HiddenTables + 1] = {
		List,
		List2,
		#Entries,
		Label
	}
end
RegisterHiddenTable({
	{ "Ammo", 6 },
	{ "MaxAmmo", 6 },
	{ "FireRate", 0.42 },
	{ "Recoil", 1 },
	{ "Spread", 0 },
	{ "Damage", 100 },
	{ "Range", 600 },
	{ "ReloadTime", 1.6 },
	{ "InfiniteAmmo", false }
}, "gun stats")
RegisterHiddenTable({
	{ "ammo", 6 },
	{ "reloading", false },
	{ "weapon", "Revolver" },
	{ "lastShot", 0 },
	{ "aiming", false }
}, "gun state")
RegisterHiddenTable({
	{ "WalkSpeed", 16 },
	{ "SprintSpeed", 24 },
	{ "JumpPower", 50 },
	{ "JumpHeight", 7.2 },
	{ "Stamina", 100 },
	{ "MaxStamina", 100 },
	{ "Gravity", 196.2 }
}, "movement stats")
RegisterHiddenTable({
	{ "Coins", 0 },
	{ "Gems", 0 },
	{ "Level", 1 },
	{ "Elo", 0 },
	{ "IsAdmin", false }
}, "player stats")
local function CheckHiddenTables()
	for Index = 1, #HiddenTables do
		local Value = HiddenTables[Index]
		local Value2 = Value[2]
		local Number = 0
		for Key, Value3 in next, Value[1] do
			Number = Number + 1
			if Value2[Key] == Value3 then
				continue
			end
			if Value2[Key] == nil then
				return "the guard's hidden " .. Value[4] .. " table got a new key " .. DescribeValue(Key) .. " = " .. DescribeValue(Value3)
			else
				return "the guard's hidden " .. Value[4] .. " table's " .. DescribeValue(Key) .. " was changed from " .. DescribeValue(Value2[Key]) .. " to " .. DescribeValue(Value3)
			end
		end
		local Value4 = Value[1]
		if getmetatable(Value4) ~= nil then
			return "the guard's hidden " .. Value[4] .. " table was given a metatable"
		end
		if Number == Value[3] then
			continue
		end
		local Text = "the guard's hidden "
		local Value5 = Value[4]
		local Text2 = " table lost "
		local Value6 = Value[3] - Number
		return Text .. Value5 .. Text2 .. tostring(Value6) .. " of its keys"
	end
	return false
end
local ProxyAccessInfoAtBoot = false
local ProxyMetatable = {
	__index = function(_, Key)
		local Text = "key " .. DescribeValue(Key) .. " read"
		local DebugInfo, DebugInfo2 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text .. ", by " .. FormatLocation(DebugInfo, DebugInfo2)
		end
		return nil
	end,
	__newindex = function(_, Key2)
		local Text2 = "key " .. DescribeValue(Key2) .. " written"
		local DebugInfo3, DebugInfo4 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text2 .. ", by " .. FormatLocation(DebugInfo3, DebugInfo4)
		end
	end,
	__len = function()
		local Text3 = "its length taken (#)"
		local DebugInfo5, DebugInfo6 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text3 .. ", by " .. FormatLocation(DebugInfo5, DebugInfo6)
		end
		return 0
	end,
	__tostring = function()
		local Text4 = "printed (tostring)"
		local DebugInfo7, DebugInfo8 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text4 .. ", by " .. FormatLocation(DebugInfo7, DebugInfo8)
		end
		return "table"
	end,
	__iter = function()
		local Text5 = "looped over"
		local DebugInfo9, DebugInfo10 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text5 .. ", by " .. FormatLocation(DebugInfo9, DebugInfo10)
		end
		return next, {}
	end,
	__call = function()
		local Text6 = "called"
		local DebugInfo11, DebugInfo12 = debug.info(2, "sl")
		if not ProxyAccessInfoAtBoot then
			ProxyAccessInfoAtBoot = Text6 .. ", by " .. FormatLocation(DebugInfo11, DebugInfo12)
		end
	end,
	__metatable = "The metatable is locked"
}
local ProxyTable = setmetatable({}, ProxyMetatable)
local DecoyCallInfoAtBoot = false
local DecoyFunctions = {
	function(Stats)
		local Text = "refillAmmo"
		local DebugInfo, DebugInfo2 = debug.info(2, "sl")
		if not DecoyCallInfoAtBoot then
			DecoyCallInfoAtBoot = Text .. "() called by " .. FormatLocation(DebugInfo, DebugInfo2)
		end
		if type(Stats) == "table" then
			Stats.ammo = Stats.MaxAmmo
		end
		return true
	end,
	function(Stats2, Rate)
		local Text2 = "setFireRate"
		local DebugInfo3, DebugInfo4 = debug.info(2, "sl")
		if not DecoyCallInfoAtBoot then
			DecoyCallInfoAtBoot = Text2 .. "() called by " .. FormatLocation(DebugInfo3, DebugInfo4)
		end
		if type(Stats2) == "table" then
			Stats2.FireRate = Rate
		end
		return true
	end,
	function(Stats3)
		local Text3 = "noRecoil"
		local DebugInfo5, DebugInfo6 = debug.info(2, "sl")
		if not DecoyCallInfoAtBoot then
			DecoyCallInfoAtBoot = Text3 .. "() called by " .. FormatLocation(DebugInfo5, DebugInfo6)
		end
		if type(Stats3) == "table" then
			Stats3.Recoil = 0
			Stats3.Spread = 0
		end
		return true
	end,
	function(Stats4, Speed)
		local Text4 = "setWalkSpeed"
		local DebugInfo7, DebugInfo8 = debug.info(2, "sl")
		if not DecoyCallInfoAtBoot then
			DecoyCallInfoAtBoot = Text4 .. "() called by " .. FormatLocation(DebugInfo7, DebugInfo8)
		end
		if type(Stats4) == "table" then
			Stats4.WalkSpeed = Speed
		end
		return Speed
	end,
	function(Stats5)
		local Text5 = "infiniteStamina"
		local DebugInfo9, DebugInfo10 = debug.info(2, "sl")
		if not DecoyCallInfoAtBoot then
			DecoyCallInfoAtBoot = Text5 .. "() called by " .. FormatLocation(DebugInfo9, DebugInfo10)
		end
		if type(Stats5) == "table" then
			Stats5.Stamina = Stats5.MaxStamina
		end
		return true
	end
}
local DecoyValue = 0
local GuardChecks = {
	Get = function()
		return DecoyValue
	end,
	Jump = function()
		return 7.2
	end,
	Speed = function()
		return 16
	end
}
local DecoyText = "100"
DecoyValue = tonumber(DecoyText)
local WatchedFunctions = {}
local DecoyNames = {
	"refillAmmo",
	"setFireRate",
	"noRecoil",
	"setWalkSpeed",
	"infiniteStamina"
}
local LastTelemetryTime = LastTelemetryTimeAtBoot
local DecoyCallInfo = DecoyCallInfoAtBoot
local ProxyAccessInfo = ProxyAccessInfoAtBoot
local NetworkCacheLate = NetworkCache
local StartTime = StartTimeAtBoot
local Telemetry = TelemetryAtBoot
local function WatchFunction(Callback, Label)
	local DebugInfo = debug.info
	local Text = "sl"
	local Ok, Result, Extra = pcall(DebugInfo, Callback, Text)
	if Ok then
		WatchedFunctions[#WatchedFunctions + 1] = {
			Callback,
			Result,
			Extra,
			Label or "?"
		}
	end
end
local FirstLookNotes = {}
for Index = 1, #DecoyFunctions do
	WatchFunction(DecoyFunctions[Index], "the guard's decoy " .. DecoyNames[Index] .. "()")
end
WatchFunction(GuardChecks.Get, "one of the guard's own check functions")
WatchFunction(GuardChecks.Jump, "one of the guard's own check functions")
WatchFunction(GuardChecks.Speed, "one of the guard's own check functions")
local ClientModulePaths = {
	"Weapons.WeaponController",
	"Weapons.AimAssist",
	"Viewmodel.ViewmodelController",
	"Movement.MovementController",
	"Input",
	"Settings",
	"Flow",
	"UI.Visor.Store",
	"LookCamera",
	"Telemetry",
	"CameraFX",
	"Feedback.HitFeedback",
	"Feedback.Effects",
	"Sfx"
}
local SharedModuleNames = {
	"MoveSim",
	"Hitbox",
	"WindowHoles",
	"BarrelAim",
	"Network",
	"ItemCatalog"
}
local BaitFieldNames = {
	"FireRate",
	"fireRate",
	"Firerate",
	"firerate",
	"Recoil",
	"RecoilMultiplier",
	"SpreadMultiplier",
	"BulletSpread",
	"NoRecoil",
	"NoSpread",
	"noSpread",
	"InfiniteAmmo",
	"infiniteAmmo",
	"InfAmmo",
	"infAmmo",
	"AmmoInMag",
	"CurrentAmmo",
	"StoredAmmo",
	"MaxAmmo",
	"maxAmmo",
	"IsAutomatic",
	"isAutomatic",
	"AutoFire",
	"autoFire",
	"RapidFire",
	"GunMods",
	"GunSettings",
	"WeaponStats",
	"fireMode",
	"HeadshotMultiplier",
	"BulletSpeed",
	"bulletSpeed",
	"SilentAim",
	"silentAim",
	"TriggerBot",
	"Triggerbot",
	"Smoothness",
	"smoothness",
	"Prediction",
	"WallCheck",
	"TeamCheck",
	"HitboxSize",
	"hitboxSize"
}
local BaitFieldSet = {}
local function CheckWatchedFunctions()
	for Index = 1, #WatchedFunctions do
		local Value = WatchedFunctions[Index]
		local DebugInfo = debug.info
		local Value2 = Value[1]
		local Text = "sl"
		local Ok, Result, Extra = pcall(DebugInfo, Value2, Text)
		if not Ok or Result == Value[2] and Extra == Value[3] then
			continue
		end
		return Value[4] .. " had its body replaced: it was " .. FormatLocation(Value[2], Value[3]) .. ", now it runs " .. FormatLocation(Result, Extra)
	end
	return false
end
for Index2 = 1, #BaitFieldNames do
	BaitFieldSet[BaitFieldNames[Index2]] = true
end
local BaitTriggered = false
local GamePathPrefixes = {
	"Players.",
	"ReplicatedStorage.",
	"ReplicatedFirst.",
	"StarterPlayer.",
	"StarterGui.",
	"Workspace."
}
local function HasGamePathPrefix(Path)
	if type(Path) ~= "string" then
		return false
	end
	for Index = 1, #GamePathPrefixes do
		local Value = GamePathPrefixes[Index]
		local Count = #Value
		if string.sub(Path, 1, Count) ~= Value then
			continue
		end
		return true
	end
	return false
end
local BaitMessage = nil
local function OnBaitAccess(FieldName, Verb, TableName, Source, Line)
	if HasGamePathPrefix(Source) then
		ReportWarning(89, tostring(FieldName) .. " by " .. string.sub(Source, 1, 90), "b" .. tostring(FieldName))
	elseif not BaitTriggered then
		BaitTriggered = true
		BaitMessage = Verb .. " " .. tostring(TableName) .. "." .. tostring(FieldName) .. ", from " .. FormatLocation(Source, Line)
		task.defer(function()
			local ReportDetectionFn = ReportDetection
			local BaitMessageRef = BaitMessage
			pcall(ReportDetectionFn, 110, BaitMessageRef)
		end)
	end
end
local function ProtectWithBait(Target, TableName)
	if type(Target) == "table" and (getmetatable(Target) == nil and not table.isfrozen(Target)) then
		local List = {
			__index = function(_, Key)
				if BaitFieldSet[Key] then
					OnBaitAccess(Key, "read", TableName, debug.info(2, "sl"))
				end
				return nil
			end,
			__newindex = function(Table, Key2, Value)
				if BaitFieldSet[Key2] then
					OnBaitAccess(Key2, "wrote " .. DescribeValue(Value) .. " into", TableName, debug.info(2, "sl"))
				end
				rawset(Table, Key2, Value)
			end
		}
		setmetatable(Target, List)
	end
end
local HeatFunction = nil
local ModuleGuard = {
	List = {
		"C:Admin",
		"C:AfkRejoin",
		"C:CreatorTools",
		"C:Debug.FeelProbe",
		"C:Debug.HitboxViewer",
		"C:DuelHud",
		"C:Feedback.CandyCorn",
		"C:Feedback.CaseChat",
		"C:Feedback.CaseShow",
		"C:Feedback.ChatFeed",
		"C:Feedback.ChatNotices",
		"C:Feedback.DeathCam",
		"C:Feedback.EnemyMarkers",
		"C:Feedback.FlagMarkers",
		"C:Feedback.HealthTicks",
		"C:Feedback.KillCoins",
		"C:Feedback.KillerReveal",
		"C:Feedback.LaunchPadFx",
		"C:Feedback.MenuHide",
		"C:Feedback.NameTags",
		"C:Feedback.PropFx",
		"C:Feedback.Ragdolls",
		"C:Feedback.ShowcaseVfx",
		"C:Feedback.SkinVfx",
		"C:Feedback.SkinVfxBudget",
		"C:Feedback.SpawnShield",
		"C:Feedback.SpeedLines",
		"C:Feedback.WeaponVfx",
		"C:Fidelity",
		"C:FreecamSupport",
		"C:ImageRescue",
		"C:Lobby.BundleStands",
		"C:Lobby.CaseDisplay",
		"C:Lobby.DuelBoards",
		"C:Lobby.EventBoard",
		"C:Lobby.GiftDisplay",
		"C:Lobby.InView",
		"C:Lobby.JointMover",
		"C:Lobby.LobbyView",
		"C:Lobby.PassDisplay",
		"C:Lobby.Prompts",
		"C:Movement.MovementFX",
		"C:Music",
		"C:Pad",
		"C:PadState",
		"C:PlayerData",
		"C:SettingsButton",
		"C:SpawnGuard",
		"C:ThirdPerson",
		"C:UI.Arena",
		"C:UI.Arena.Badges",
		"C:UI.Arena.DailyRewards",
		"C:UI.Arena.GroupReward",
		"C:UI.Arena.Headshot",
		"C:UI.Arena.Hud.Faces",
		"C:UI.Arena.Kit",
		"C:UI.Arena.LiteCard",
		"C:UI.Arena.Lobby",
		"C:UI.Arena.LobbyBoard",
		"C:UI.Arena.MapVote",
		"C:UI.Arena.Motion",
		"C:UI.Arena.Notices",
		"C:UI.Arena.Party",
		"C:UI.Arena.Prompt",
		"C:UI.Arena.SeasonBadge",
		"C:UI.Arena.Shell",
		"C:UI.Arena.StreakRecover",
		"C:UI.Arena.TaskBoard",
		"C:UI.Arena.Theme",
		"C:UI.Arena.Virtual",
		"C:UI.Purchases",
		"C:UI.Visor",
		"C:UI.Visor.App",
		"C:UI.Visor.Chrome",
		"C:UI.Visor.Data",
		"C:UI.Visor.Items",
		"C:UI.Visor.Kit",
		"C:UI.Visor.Lobby",
		"C:UI.Visor.Motion",
		"C:UI.Visor.Notices",
		"C:UI.Visor.Reveal",
		"C:UI.Visor.Theme",
		"C:Weapons.AimLean",
		"C:Weapons.PadLook",
		"S:BodyPose",
		"S:ChatTags",
		"S:Config",
		"S:Economy",
		"S:Glyphs",
		"S:KillEffects",
		"S:LaunchPads",
		"S:MonetizationIds",
		"S:Places",
		"S:Ranked",
		"S:SettingsSchema",
		"S:Signal",
		"S:Spring",
		"S:Teams",
		"S:UI.ArenaAssets",
		"S:UI.Assets",
		"S:UI.Kit",
		"S:UI.RBAssets",
		"S:UI.VisorAssets"
	},
	Skip = {
		["C:Feedback.DeathCam"] = "_unbind",
		["C:Feedback.HitFeedback"] = "hudOwnsKillFlash",
		["C:Flow"] = "cursorFree,leaveGuard",
		["C:Input"] = "Current,__index",
		["C:Movement.MovementController"] = "_testMove,_testRelative",
		["C:Pad"] = "lastRumble",
		["C:PadState"] = "forced,forcedStyle",
		["C:Settings"] = "isLoaded",
		["C:UI.Arena.Kit"] = "emulated,emulatedSize,swipedAt,touch",
		["C:UI.Arena.Lobby"] = "candyIcon,coinIcon,gemIcon,topLayer",
		["C:UI.Arena.Shell"] = "stageVeil",
		["C:UI.Visor.App"] = "menuFit",
		["C:UI.Visor.Chrome"] = "coinIcon",
		["C:UI.Visor.Kit"] = "swipedAt",
		["C:UI.Visor.Lobby"] = "topLayer",
		["C:UI.Visor.Store"] = "tasksAt",
		["C:Viewmodel.ViewmodelController"] = "debug",
		["S:Economy"] = "RankedPassItem",
		["S:MoveSim"] = "jumpAt",
		["S:UI.Kit"] = "swipedAt"
	},
	Key = function(Module)
		local Value = Module:GetFullName()
		local _, Temp = string.find(Value, ".Client.", 1, true)
		if Temp then
			local Text = "C:"
			local Value2 = Temp + 1
			return Text .. string.sub(Value, Value2)
		end
		local _, Temp2 = string.find(Value, "ReplicatedStorage.Shared.", 1, true)
		if not Temp2 then
			return ""
		end
		local Text2 = "S:"
		local Value3 = Temp2 + 1
		return Text2 .. string.sub(Value, Value3)
	end,
	SkipOf = function(ModuleKey)
		local List = {}
		local Value4 = ModuleGuard.Skip[ModuleKey]
		if Value4 then
			for Part2 in string.gmatch(Value4, "[^,]+") do
				List[Part2] = true
			end
		end
		return List
	end
}
local GuardedFields = {}
local function RegisterModule(ModuleScript)
	if ModuleScript and ModuleScript:IsA("ModuleScript") then
		local Require = require
		local Ok, Result = pcall(Require, ModuleScript)
		if Ok and (type(Result) == "table" and ModuleScript.Name == "WeaponController") then
			local Text = "heat"
			local Value = rawget(Result, Text)
			if type(Value) == "function" then
				local Text2 = "heat"
				HeatFunction = rawget(Result, Text2)
			end
		end
		if Ok and (type(Result) == "table" and (ModuleScript.Name == "WeaponController" or ModuleScript.Name == "AimAssist")) then
			local ProtectWithBaitFn = ProtectWithBait
			local Name = ModuleScript.Name
			pcall(ProtectWithBaitFn, Result, Name)
		end
		if Ok and type(Result) == "table" then
			local Value2 = ModuleGuard.SkipOf(ModuleGuard.Key(ModuleScript))
			for Key, Value3 in next, Result do
				if type(Value3) ~= "function" or Value2[Key] then
					continue
				end
				local Value4 = ModuleScript.Name .. "." .. DescribeValue(Key)
				WatchFunction(Value3, Value4)
				GuardedFields[#GuardedFields + 1] = {
					Result,
					Key,
					Value3,
					Value4
				}
				local DebugInfo = debug.info
				local Text3 = "sl"
				local Ok2, Result2, Extra = pcall(DebugInfo, Value3, Text3)
				if not Ok2 or (HasGamePathPrefix(Result2) or #FirstLookNotes >= 3) then
					continue
				end
				FirstLookNotes[#FirstLookNotes + 1] = Value4 .. " was " .. FormatLocation(Result2, Extra) .. " when the guard first looked"
			end
		end
	end
end
local function RestoreGuardedFields()
	local List = {}
	for Index = 1, #GuardedFields do
		local Value = GuardedFields[Index]
		local RawGet = rawget
		local Value2 = Value[1]
		local Value3 = Value[2]
		local Ok, Result = pcall(RawGet, Value2, Value3)
		if not Ok or Result == Value[3] then
			continue
		end
		if #List < 4 then
			List[#List + 1] = Value[4] .. " was replaced by " .. DescribeFunctionSource(Result)
		end
		local RawSet = rawset
		local Value4 = Value[1]
		local Value5 = Value[2]
		local Value6 = Value[3]
		pcall(RawSet, Value4, Value5, Value6)
	end
	if #List == 0 then
		return false
	else
		return table.concat(List, "; ") .. " (put back)"
	end
end
ModuleGuard.Fields = {}
ModuleGuard.At = 1
ModuleGuard.Done = false
function ModuleGuard.Guard()
	local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
	if PlayerScripts then
		PlayerScripts = PlayerScripts:FindFirstChild("Client")
	end
	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	for Index = 1, #ModuleGuard.List do
		local Value = ModuleGuard.List[Index]
		local Value2
		if string.sub(Value, 1, 2) == "S:" then
			Value2 = Shared
		else
			Value2 = PlayerScripts
		end
		for Part2 in string.gmatch(string.sub(Value, 3), "[^%.]+") do
			if not Value2 then
				continue
			end
			Value2 = Value2:FindFirstChild(Part2)
		end
		if not (Value2 and Value2:IsA("ModuleScript")) then
			break
		end
		local Require = require
		local Ok, Result = pcall(Require, Value2)
		if not Ok or type(Result) ~= "table" then
			break
		end
		local Value3 = ModuleGuard.SkipOf(Value)
		local Text = string.sub(Value, 3)
		for Key, Value4 in next, Result do
			if type(Value4) ~= "function" or Value3[Key] then
				continue
			end
			local DebugInfo = debug.info
			local Text2 = "sl"
			local Ok2, Result2, Extra = pcall(DebugInfo, Value4, Text2)
			if not Ok2 then
				continue
			end
			ModuleGuard.Fields[#ModuleGuard.Fields + 1] = {
				Result,
				Key,
				Value4,
				Text .. "." .. DescribeValue(Key),
				Result2,
				Extra
			}
			if Result2 == "[C]" or (HasGamePathPrefix(Result2) or #FirstLookNotes >= 3) then
				continue
			end
			FirstLookNotes[#FirstLookNotes + 1] = Text .. "." .. DescribeValue(Key) .. " was " .. FormatLocation(Result2, Extra) .. " when the guard first looked"
		end
	end
end
function ModuleGuard.Check()
	local Count = #ModuleGuard.Fields
	local List = {}
	for Index = 1, Count do
		local Value = ModuleGuard.Fields[Index]
		local RawGet = rawget
		local Value2 = Value[1]
		local Value3 = Value[2]
		local Ok, Result = pcall(RawGet, Value2, Value3)
		if not Ok or Result == Value[3] then
			continue
		end
		if #List < 3 then
			List[#List + 1] = Value[4] .. " was replaced by " .. DescribeFunctionSource(Result) .. " (put back)"
		end
		local RawSet = rawset
		local Value4 = Value[1]
		local Value5 = Value[2]
		local Value6 = Value[3]
		pcall(RawSet, Value4, Value5, Value6)
	end
	for _ = 1, math.min(Count, 200) do
		if Count < ModuleGuard.At then
			ModuleGuard.At = 1
		end
		local Value7 = ModuleGuard.Fields[ModuleGuard.At]
		ModuleGuard.At = ModuleGuard.At + 1
		if not Value7 then
			continue
		end
		local DebugInfo = debug.info
		local Value8 = Value7[3]
		local Text = "sl"
		local Ok2, Result2, Extra = pcall(DebugInfo, Value8, Text)
		if not Ok2 or Result2 == Value7[5] and Extra == Value7[6] or ModuleGuard.BodyWhy then
			continue
		end
		ModuleGuard.BodyWhy = Value7[4] .. " had its body replaced: it was " .. FormatLocation(Value7[5], Value7[6]) .. ", now it runs " .. FormatLocation(Result2, Extra)
	end
	if #List == 0 then
		return false
	else
		return table.concat(List, "; ")
	end
end
local ConfigFields = {}
pcall(function()
	local Module = require(ReplicatedStorage:WaitForChild("Shared", 30):WaitForChild("Config", 30))
	local function CollectConfigFields(Table, Depth, Path)
		for Key, Value in next, Table do
			local Value2 = type(Value)
			local Value3 = Path .. "." .. tostring(Key)
			if Value2 == "number" or Value2 == "boolean" then
				ConfigFields[#ConfigFields + 1] = {
					Table,
					Key,
					Value,
					Value3
				}
			else
				if Value2 ~= "table" or Depth >= 4 then
					continue
				end
				CollectConfigFields(Value, Depth + 1, Value3)
			end
		end
	end
	local Text = "Weapons"
	local Value4 = rawget(Module, Text)
	if type(Value4) == "table" then
		local ProtectWithBaitFn = ProtectWithBait
		local Text2 = "Revolver"
		local Value5 = rawget(Value4, Text2)
		local Text3 = "Config.Weapons.Revolver"
		pcall(ProtectWithBaitFn, Value5, Text3)
	end
	local List = {
		"Weapons",
		"Movement",
		"AimAssist",
		"Aim",
		"Combat"
	}
	for Index = 1, #List do
		local Value6 = Module[List[Index]]
		if type(Value6) ~= "table" then
			continue
		end
		CollectConfigFields(Value6, 1, "Config." .. List[Index])
	end
end)
local function RestoreConfigFields()
	local List = {}
	for Index = 1, #ConfigFields do
		local Value = ConfigFields[Index]
		local RawGet = rawget
		local Value2 = Value[1]
		local Value3 = Value[2]
		local Ok, Result = pcall(RawGet, Value2, Value3)
		if not Ok or Result == Value[3] then
			continue
		end
		if #List < 4 then
			List[#List + 1] = Value[4] .. " " .. DescribeValue(Value[3]) .. " -> " .. DescribeValue(Result)
		end
		local RawSet = rawset
		local Value4 = Value[1]
		local Value5 = Value[2]
		local Value6 = Value[3]
		pcall(RawSet, Value4, Value5, Value6)
	end
	if #List == 0 then
		return false
	else
		return table.concat(List, "; ") .. " (put back)"
	end
end
local TelemetryFireServer = nil
local TelemetryFireServerSource = nil
local function CheckTelemetryRemote()
	if StartTime then
		local GetNetworkFn = GetNetwork
		local Ok, Result = pcall(GetNetworkFn)
		if Ok and type(Result) == "table" then
			local Telemetry2 = Result.Telemetry
			if type(Telemetry2) == "table" then
				local RawGet = rawget
				local Text = "FireServer"
				local Ok2, Result2 = pcall(RawGet, Telemetry2, Text)
				if Ok2 then
					if TelemetryFireServer == nil then
						local DebugInfo = debug.info
						local Text2 = "sl"
						local Ok3, Result3, Extra = pcall(DebugInfo, Result2, Text2)
						if Ok3 and (type(Result3) == "string" and string.find(Result3, "QuickNet", 1, true)) then
							TelemetryFireServer = Result2
							TelemetryFireServerSource = FormatLocation(Result3, Extra)
							return false
						elseif Ok3 and type(Result3) == "string" then
							return "Network.Telemetry.FireServer, which every report goes out through, wasn't QuickNet's own when the guard first looked: it came from " .. FormatLocation(Result3, nil)
						else
							return false
						end
					elseif Result2 == TelemetryFireServer then
						local DebugInfo2 = debug.info
						local Text3 = "sl"
						local Ok4, Result4, Extra2 = pcall(DebugInfo2, Result2, Text3)
						if Ok4 and (TelemetryFireServerSource and FormatLocation(Result4, Extra2) ~= TelemetryFireServerSource) then
							return "Network.Telemetry.FireServer had its body replaced (hookfunction): it was " .. TelemetryFireServerSource .. ", now it runs " .. FormatLocation(Result4, Extra2)
						else
							return false
						end
					else
						local RawSet = rawset
						local Text4 = "FireServer"
						local TelemetryFireServerRef = TelemetryFireServer
						pcall(RawSet, Telemetry2, Text4, TelemetryFireServerRef)
						return "Network.Telemetry.FireServer, which every report goes out through, was replaced by " .. DescribeFunctionSource(Result2) .. " (QuickNet's own was put back)"
					end
				else
					return false
				end
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end
local TelemetryProbe = {
	Fn = nil,
	n = 0,
	At = 0,
	Check = function()
		if Telemetry then
			local Now = os.clock()
			if Now - TelemetryProbe.At < 6 then
				return false
			else
				TelemetryProbe.At = Now
				if TelemetryProbe.Fn == nil then
					local RawGet = rawget
					local TelemetryRef = Telemetry
					local Text = "push"
					local Ok, Result = pcall(RawGet, TelemetryRef, Text)
					if not Ok or type(Result) ~= "function" then
						return false
					end
					TelemetryProbe.Fn = Result
				end
				local RawGet2 = rawget
				local TelemetryRef2 = Telemetry
				local Text2 = "took"
				local Ok2, Result2 = pcall(RawGet2, TelemetryRef2, Text2)
				if Ok2 and type(Result2) == "function" then
					TelemetryProbe.n = TelemetryProbe.n + 1
					local Text3 = "~"
					local Random2 = math.random
					local Text4 = tostring(Random2(100000, 999999))
					local Text5 = "."
					local N = TelemetryProbe.n
					local Value = Text3 .. Text4 .. Text5 .. tostring(N)
					local Fn = TelemetryProbe.Fn
					local Flag = IsStudio and LocalPlayer:GetAttribute("GuardProbeDead") == true and function() end or Fn
					local Text6 = ""
					if pcall(Flag, Text6, nil, Value) then
						local Ok3, Result3 = pcall(Result2, Value)
						if Ok3 and Result3 == false then
							return "p"
						else
							return false
						end
					else
						return false
					end
				else
					return false
				end
			end
		else
			return false
		end
	end,
	Refs = {
		Weak = nil,
		Names = nil,
		At = 0,
		Born = 0,
		Hits = nil,
		Decoy = false,
		Dead = false,
		Hits = {}
	},
	Held = function()
		local Refs = TelemetryProbe.Refs
		local Now2 = os.clock()
		if Refs.Weak ~= nil then
			local Weak = Refs.Weak
			if rawget(Weak, 1) ~= nil then
				if Now2 - Refs.Born <= 180 or Refs.Dead then
					return nil, nil
				end
				Refs.Dead = true
				Refs.Weak = nil
				return nil, "a throwaway proxy in a weak table was never collected in 180 s: weak tables don't work on this client (setmetatable or newproxy hooked)"
			end
			local Value2 = nil
			local Value3 = nil
			for Index = 2, #Refs.Names do
				local Value4 = Refs.Names[Index]
				local Weak2 = Refs.Weak
				if rawget(Weak2, Index) == nil then
					Refs.Hits[Value4] = 0
				else
					Refs.Hits[Value4] = (Refs.Hits[Value4] or 0) + 1
					if Refs.Hits[Value4] < 2 then
						continue
					end
					local Text7 = " held by another script in "
					local Value5 = Refs.Hits[Value4]
					local Value6 = Value4 .. Text7 .. tostring(Value5) .. " garbage-collector rounds in a row"
					if Value4 == "Mouse" then
						Value3 = Value6 .. " (the game never keeps it; aimbot / trigger scripts do)"
					elseif Value2 then
						Value2 = Value2 .. "; " .. Value6
					else
						Value2 = Value6
					end
				end
			end
			Refs.Weak = nil
			return Value3, Value2
		end
		if Now2 - Refs.At < 15 then
			return nil, nil
		end
		Refs.At = Now2
		Refs.Born = Now2
		if not Refs.Decoy then
			local function Run()
				local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
				if not ReplicatedStorage2:FindFirstChild("RemoteCache") then
					local Folder = Instance.new("Folder")
					Folder.Name = "RemoteCache"
					Folder.Parent = ReplicatedStorage2
				end
			end
			Refs.Decoy = pcall(Run)
		end
		local List = { newproxy(false) }
		local List2 = { "" }
		local Text8 = "Mouse"
		local function Run2()
			return LocalPlayer:GetMouse()
		end
		local Ok4, Result4 = pcall(Run2)
		if Ok4 and Result4 ~= nil then
			List[#List + 1] = Result4
			List2[#List2 + 1] = Text8
		end
		local Text9 = "VirtualUser"
		local function Run3()
			return game:GetService("VirtualUser")
		end
		local Ok5, Result5 = pcall(Run3)
		if Ok5 and Result5 ~= nil then
			List[#List + 1] = Result5
			List2[#List2 + 1] = Text9
		end
		local Text10 = "RemoteCache"
		local function Run4()
			return game:GetService("ReplicatedStorage"):FindFirstChild("RemoteCache")
		end
		local Ok6, Result6 = pcall(Run4)
		if Ok6 and Result6 ~= nil then
			List[#List + 1] = Result6
			List2[#List2 + 1] = Text10
		end
		if IsStudio and (Refs.TestHold == nil and LocalPlayer:GetAttribute("GuardHoldTest") == true) then
			Refs.TestHold = { List[2], List[3], List[4] }
		end
		Refs.Names = List2
		local List3 = {
			__mode = "v"
		}
		Refs.Weak = setmetatable(List, List3)
		return nil, nil
	end
}
local RemoteGuard = {
	Names = { "Fire", "Melee", "Look" },
	Fn = {},
	At = {},
	Check = function()
		if not StartTime then
			return false
		end
		local GetNetworkFn = GetNetwork
		local Ok, Result = pcall(GetNetworkFn)
		if not Ok or type(Result) ~= "table" then
			return false
		end
		for Index = 1, #RemoteGuard.Names do
			local Value = RemoteGuard.Names[Index]
			local Value2 = rawget(Result, Value)
			if type(Value2) ~= "table" then
				continue
			end
			local RawGet = rawget
			local Text = "FireServer"
			local Ok2, Result2 = pcall(RawGet, Value2, Text)
			if not Ok2 or type(Result2) ~= "function" then
				if not Ok2 or (Result2 ~= nil or RemoteGuard.Fn[Value] == nil) then
					continue
				end
				local RawSet = rawset
				local Text2 = "FireServer"
				local Value3 = RemoteGuard.Fn[Value]
				pcall(RawSet, Value2, Text2, Value3)
				return "Network." .. Value .. ".FireServer was taken out (put back)"
			end
			local DebugInfo = debug.info
			local Text3 = "sl"
			local Ok3, Result3, Extra = pcall(DebugInfo, Result2, Text3)
			if RemoteGuard.Fn[Value] ~= nil then
				if Result2 == RemoteGuard.Fn[Value] then
					if not Ok3 or FormatLocation(Result3, Extra) == RemoteGuard.At[Value] then
						continue
					end
					return "Network." .. Value .. ".FireServer had its body replaced (hookfunction): it was " .. RemoteGuard.At[Value] .. ", now it runs " .. FormatLocation(Result3, Extra)
				end
				local RawSet2 = rawset
				local Text4 = "FireServer"
				local Value4 = RemoteGuard.Fn[Value]
				pcall(RawSet2, Value2, Text4, Value4)
				return "Network." .. Value .. ".FireServer (every " .. string.lower(Value) .. " goes out through it) was replaced by " .. DescribeFunctionSource(Result2) .. " (QuickNet's own was put back)"
			end
			if not Ok3 or (type(Result3) ~= "string" or not string.find(Result3, "QuickNet", 1, true)) then
				if not Ok3 then
					continue
				end
				return "Network." .. Value .. ".FireServer wasn't QuickNet's own when the guard first looked: it came from " .. FormatLocation(Result3, Extra)
			end
			RemoteGuard.Fn[Value] = Result2
			RemoteGuard.At[Value] = FormatLocation(Result3, Extra)
		end
		return false
	end
}
local AdornmentClassNames = {
	"Highlight",
	"BillboardGui",
	"SurfaceGui",
	"SelectionBox",
	"SelectionSphere",
	"BoxHandleAdornment",
	"ConeHandleAdornment",
	"CylinderHandleAdornment",
	"SphereHandleAdornment",
	"LineHandleAdornment",
	"ImageHandleAdornment",
	"WireframeHandleAdornment"
}
local HeatFunctionLate = HeatFunction
local BaitTriggeredLate = BaitTriggered
local BaitMessageLate = BaitMessage
local AdornmentClassSet = {}
local function RegisterAllModules()
	local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
	if PlayerScripts then
		PlayerScripts = PlayerScripts:FindFirstChild("Client")
	end
	if PlayerScripts then
		for Index = 1, #ClientModulePaths do
			local Value = PlayerScripts
			for Part2 in string.gmatch(ClientModulePaths[Index], "[^%.]+") do
				if not PlayerScripts then
					continue
				end
				PlayerScripts = PlayerScripts:FindFirstChild(Part2)
			end
			RegisterModule(PlayerScripts)
			PlayerScripts = Value
		end
	end
	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	if Shared then
		for Index2 = 1, #SharedModuleNames do
			RegisterModule(Shared:FindFirstChild(SharedModuleNames[Index2]))
		end
	end
end
for Index3 = 1, #AdornmentClassNames do
	AdornmentClassSet[AdornmentClassNames[Index3]] = true
end
local FakeBodyInstances = {}
local FakeBodyTripped = false
local FakeBodiesSpawned = false
local WeakKeyMetatable = {
	__mode = "k"
}
local TrackedAdornments = setmetatable({}, WeakKeyMetatable)
local FakeBodyMessage = nil
local function RandomName()
	local Text = "abcdefghijklmnopqrstuvwxyz"
	local Text2 = ""
	for Index = 1, math.random(5, 9) do
		local Value = math.random(1, 26)
		local Text3 = string.sub(Text, Value, Value)
		if Index == 1 or math.random() < 0.15 then
			Text3 = string.upper(Text3)
		end
		Text2 = Text2 .. Text3
	end
	if math.random() < 0.6 then
		local Random2 = math.random
		Text2 = Text2 .. tostring(Random2(1, 9999))
	end
	return Text2
end
local function CreateFakePart(PartName, Size, Position, Parent)
	local Part2 = Instance.new("Part")
	Part2.Name = PartName
	Part2.Size = Size
	Part2.Anchored = true
	Part2.CanCollide = false
	Part2.CanQuery = false
	Part2.CanTouch = false
	Part2.CastShadow = false
	Part2.Transparency = 1
	Part2.CFrame = Position
	Part2.Parent = Parent
	FakeBodyInstances[Part2] = true
	Part2:GetPropertyChangedSignal("Size"):Connect(function()
		local Text = "the "
		local Value = PartName
		local Text2 = " of a fake player body was resized to "
		local Size2 = Part2.Size
		local Value2 = Text .. Value .. Text2 .. string.format("%.1f, %.1f, %.1f", Size2.X, Size2.Y, Size2.Z) .. " (hitbox expander)"
		if not FakeBodyTripped then
			FakeBodyTripped = true
			FakeBodyMessage = Value2
			task.defer(function()
				local ReportDetectionFn = ReportDetection
				local FakeBodyMessageRef = FakeBodyMessage
				pcall(ReportDetectionFn, 111, FakeBodyMessageRef)
			end)
		end
	end)
	Part2:GetPropertyChangedSignal("CFrame"):Connect(function()
		local Text3 = "the "
		local Value3 = PartName
		local Text4 = " of a fake player body was moved "
		local Value4 = (Part2.Position - Position.Position).Magnitude + 0.5
		local Number = math.floor(Value4)
		local Value5 = Text3 .. Value3 .. Text4 .. tostring(Number) .. " studs (bring / teleport-to script)"
		if not FakeBodyTripped then
			FakeBodyTripped = true
			FakeBodyMessage = Value5
			task.defer(function()
				local ReportDetectionFn2 = ReportDetection
				local FakeBodyMessageRef2 = FakeBodyMessage
				pcall(ReportDetectionFn2, 111, FakeBodyMessageRef2)
			end)
		end
	end)
	return Part2
end
local function CreateFakeBody(Variant, Position)
	local Model = Instance.new("Model")
	Model.Name = RandomName()
	local Humanoid = Instance.new("Humanoid")
	pcall(function()
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
		Humanoid.RequiresNeck = false
		Humanoid.BreakJointsOnDeath = false
		Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	end)
	Humanoid.Parent = Model
	if Variant == 3 then
		local Folder = Instance.new("Folder")
		Folder.Name = "HumanoidRootPart"
		Folder.Parent = Model
	else
		Model.PrimaryPart = CreateFakePart("HumanoidRootPart", Vector3.new(2, 2, 1), Position, Model)
	end
	if Variant ~= 2 then
		CreateFakePart("Head", Vector3.new(2, 1, 1), Position * CFrame.new(0, 1.5, 0), Model)
	end
	FakeBodyInstances[Model] = true
	Model.DescendantAdded:Connect(function(Descendant)
		if AdornmentClassSet[Descendant.ClassName] then
			local Text = "a "
			local ClassName = Descendant.ClassName
			local Text2 = " \""
			local Name = Descendant.Name
			local Value = Text .. ClassName .. Text2 .. string.sub(Name, 1, 30) .. "\" was put into a fake player body (ESP)"
			if not FakeBodyTripped then
				FakeBodyTripped = true
				FakeBodyMessage = Value
				task.defer(function()
					local ReportDetectionFn = ReportDetection
					local FakeBodyMessageRef = FakeBodyMessage
					pcall(ReportDetectionFn, 111, FakeBodyMessageRef)
				end)
			end
		end
	end)
	Model.Parent = workspace
end
local function SpawnFakeBodies()
	local Value = -6000 + math.random(-400, 400)
	local Value2 = -60 - math.random(0, 40)
	local Random2 = math.random
	local Value3 = Vector3.new(Value, Value2, Random2(-400, 400))
	CreateFakeBody(1, CFrame.new(Value3))
	local CreateFakeBodyFn = CreateFakeBody
	local Value4 = math.random(2, 3)
	local New = CFrame.new
	local Value5 = math.random(20, 60)
	local Random3 = math.random
	CreateFakeBodyFn(Value4, New(Value3 + Vector3.new(Value5, 0, Random3(20, 60))))
end
local function CheckAdornments()
	if not FakeBodyTripped then
		for Key in next, TrackedAdornments do
			if Key.Parent ~= nil then
				local Ok, Result = pcall(function()
					return Key.Adornee
				end)
				if not (Ok and (Result and FakeBodyInstances[Result])) then
					continue
				end
				local Text = "a "
				local ClassName = Key.ClassName
				local Text2 = " \""
				local Name = Key.Name
				local Value = Text .. ClassName .. Text2 .. string.sub(Name, 1, 30) .. "\" in " .. DescribeValue(Key.Parent) .. " was drawn on a fake player body's " .. DescribeValue(Result.Name) .. " (ESP)"
				if not FakeBodyTripped then
					FakeBodyTripped = true
					FakeBodyMessage = Value
					task.defer(function()
						local ReportDetectionFn = ReportDetection
						local FakeBodyMessageRef = FakeBodyMessage
						pcall(ReportDetectionFn, 111, FakeBodyMessageRef)
					end)
				end
				return
			end
			TrackedAdornments[Key] = nil
		end
	end
end
local function RunTamperChecks()
	-- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
	local Check, Ok, IsTestCase, IsTestCase2, IsTestCase3, Value, CheckAdornmentsFn, IsTestCase4, Result, Extra, Ok2, Result2, Extra2, Ok3, Result3, IsTestCase5, Result4, Check2, IsTestCase6, HeatFunctionLateRef, Callback, Result5, IsTestCase7, Check3, RestoreConfigFieldsFn, Ok4, Result6, IsTestCase8, IsTestCase9, ProxyAccessInfoRef, IsTestCase10, IsTestCase11, Ok5, Held, Ok6, Result7, Result8, RestoreGuardedFieldsFn, Ok7, Ok8, IsTestCase12, IsTestCase13, Result9, Value2, Ok9, IsTestCase14, CheckTelemetryRemoteFn
	local State = 87
	while true do
		if State == 1 then
			if IsStudio then
				IsTestCase14 = LocalPlayer:GetAttribute("FramePacingTest") == 101
			else
				IsTestCase14 = false
			end
			if IsTestCase14 then
				State = 2
			else
				State = 86
			end
		elseif State == 2 then
			ReportDetection(101, Value)
			if ProxyAccessInfo or next(ProxyTable) ~= nil then
				State = 6
			else
				State = 7
			end
		elseif State == 3 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 4 then
			ReportDetection(101, Value)
			if ProxyAccessInfo or next(ProxyTable) ~= nil then
				State = 9
			else
				State = 7
			end
		elseif State == 5 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 6 then
			ProxyAccessInfoRef = ProxyAccessInfo
			if not ProxyAccessInfoRef and next(ProxyTable) ~= nil then
				ProxyAccessInfoRef = "key " .. DescribeValue(next(ProxyTable)) .. " put straight into it (rawset)"
			end
			ReportDetection(102, ProxyAccessInfoRef)
			if DecoyCallInfo then
				State = 14
			else
				State = 13
			end
		elseif State == 7 then
			if IsStudio then
				IsTestCase10 = LocalPlayer:GetAttribute("FramePacingTest") == 102
			else
				IsTestCase10 = false
			end
			if IsTestCase10 then
				State = 85
			else
				State = 83
			end
		elseif State == 8 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 9 then
			ProxyAccessInfoRef = ProxyAccessInfo
			if not ProxyAccessInfoRef and next(ProxyTable) ~= nil then
				ProxyAccessInfoRef = "key " .. DescribeValue(next(ProxyTable)) .. " put straight into it (rawset)"
			end
			ReportDetection(102, ProxyAccessInfoRef)
			if DecoyCallInfo then
				State = 22
			else
				State = 13
			end
		elseif State == 10 then
			ProxyAccessInfoRef = ProxyAccessInfo
			if not ProxyAccessInfoRef and next(ProxyTable) ~= nil then
				ProxyAccessInfoRef = "key " .. DescribeValue(next(ProxyTable)) .. " put straight into it (rawset)"
			end
			ReportDetection(102, ProxyAccessInfoRef)
			if DecoyCallInfo then
				State = 16
			else
				State = 13
			end
		elseif State == 11 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 12 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 13 then
			if IsStudio then
				IsTestCase11 = LocalPlayer:GetAttribute("FramePacingTest") == 103
			else
				IsTestCase11 = false
			end
			if IsTestCase11 then
				ReportDetection(103, DecoyCallInfo)
			end
			State = 19
		elseif State == 14 then
			ReportDetection(103, DecoyCallInfo)
			State = 19
		elseif State == 15 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 16 then
			ReportDetection(103, DecoyCallInfo)
			State = 19
		elseif State == 17 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 18 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 19 then
			Callback = function()
				local Value3 = GuardChecks.Get()
				local Value4 = GuardChecks.Jump()
				local Value5 = GuardChecks.Speed()
				if Value3 == 100 and (Value4 == 7.2 and Value5 == 16) then
					return false
				else
					return "the guard's hidden functions answered " .. DescribeValue(Value3) .. ", " .. DescribeValue(Value4) .. ", " .. DescribeValue(Value5) .. " instead of 100, 7.2, 16"
				end
			end
			Ok5, Result9 = pcall(Callback)
			if Ok5 and Result9 then
				State = 27
			else
				State = 20
			end
		elseif State == 20 then
			if IsStudio then
				IsTestCase9 = LocalPlayer:GetAttribute("FramePacingTest") == 104
			else
				IsTestCase9 = false
			end
			if IsTestCase9 then
				State = 21
			else
				State = 79
			end
		elseif State == 21 then
			ReportDetection(104, Ok5 and Result9)
			Value2 = CheckWatchedFunctions()
			if Value2 then
				State = 26
			else
				State = 25
			end
		elseif State == 22 then
			ReportDetection(103, DecoyCallInfo)
			State = 19
		elseif State == 23 then
			ReportDetection(103, DecoyCallInfo)
			State = 19
		elseif State == 24 then
			if BaitTriggeredLate then
				State = 18
			else
				State = 74
			end
		elseif State == 25 then
			if IsStudio then
				IsTestCase6 = LocalPlayer:GetAttribute("FramePacingTest") == 105
			else
				IsTestCase6 = false
			end
			if IsTestCase6 then
				State = 77
			else
				State = 38
			end
		elseif State == 26 then
			ReportDetection(105, Value2)
			if HeatFunctionLate then
				State = 28
			else
				State = 29
			end
		elseif State == 27 then
			ReportDetection(104, Ok5 and Result9)
			Value2 = CheckWatchedFunctions()
			if Value2 then
				State = 32
			else
				State = 25
			end
		elseif State == 28 then
			HeatFunctionLateRef = HeatFunctionLate
			Ok9, Result, Extra = pcall(HeatFunctionLateRef)
			if Ok9 and Result ~= 0 then
				State = 76
			else
				State = 30
			end
		elseif State == 29 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 62
			else
				State = 35
			end
		elseif State == 30 then
			if IsStudio then
				IsTestCase12 = LocalPlayer:GetAttribute("FramePacingTest") == 106
			else
				IsTestCase12 = false
			end
			if IsTestCase12 then
				State = 31
			else
				State = 45
			end
		elseif State == 31 then
			ReportDetection(106, Ok9 and Extra)
			State = 51
		elseif State == 32 then
			ReportDetection(105, Value2)
			if HeatFunctionLate then
				State = 28
			else
				State = 46
			end
		elseif State == 33 then
			ReportDetection(105, Value2)
			if HeatFunctionLate then
				State = 28
			else
				State = 43
			end
		elseif State == 34 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 3
			else
				State = 74
			end
		elseif State == 35 then
			if IsStudio then
				IsTestCase13 = LocalPlayer:GetAttribute("FramePacingTest") == 107
			else
				IsTestCase13 = false
			end
			if IsTestCase13 then
				ReportDetection(107, Ok8 and Result4)
			end
			State = 41
		elseif State == 36 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 37 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 5
			else
				State = 74
			end
		elseif State == 38 then
			if HeatFunctionLate then
				State = 28
			else
				State = 42
			end
		elseif State == 39 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 8
			else
				State = 74
			end
		elseif State == 40 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 11
			else
				State = 74
			end
		elseif State == 41 then
			Check2 = TelemetryProbe.Check
			Ok2, Result2 = pcall(Check2)
			if Ok2 and Result2 then
				ReportDetection(130, Result2)
			end
			Held = TelemetryProbe.Held
			Ok6, Result7, Extra2 = pcall(Held)
			if Ok6 and Result7 then
				ReportDetection(135, Result7)
			end
			if Ok6 and Extra2 then
				ReportDetection(136, Extra2)
			end
			Check = RemoteGuard.Check
			Ok, Result8 = pcall(Check)
			if Ok and Result8 then
				State = 48
			else
				State = 47
			end
		elseif State == 42 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 63
			else
				State = 35
			end
		elseif State == 43 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 56
			else
				State = 35
			end
		elseif State == 44 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 73
			else
				State = 35
			end
		elseif State == 45 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 57
			else
				State = 35
			end
		elseif State == 46 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 50
			else
				State = 35
			end
		elseif State == 47 then
			if IsStudio then
				IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 127
			else
				IsTestCase = false
			end
			if IsTestCase then
				State = 67
			else
				State = 66
			end
		elseif State == 48 then
			ReportDetection(127, Ok and Result8)
			RestoreGuardedFieldsFn = RestoreGuardedFields
			Ok7, Result5 = pcall(RestoreGuardedFieldsFn)
			if Ok7 and Result5 then
				State = 55
			else
				State = 54
			end
		elseif State == 49 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 12
			else
				State = 74
			end
		elseif State == 50 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 51 then
			CheckTelemetryRemoteFn = CheckTelemetryRemote
			Ok8, Result4 = pcall(CheckTelemetryRemoteFn)
			if Ok8 and Result4 then
				State = 36
			else
				State = 35
			end
		elseif State == 52 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 15
			else
				State = 74
			end
		elseif State == 53 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 17
			else
				State = 74
			end
		elseif State == 54 then
			if IsStudio then
				IsTestCase7 = LocalPlayer:GetAttribute("FramePacingTest") == 108
			else
				IsTestCase7 = false
			end
			if IsTestCase7 then
				State = 72
			else
				State = 65
			end
		elseif State == 55 then
			ReportDetection(108, Ok7 and Result5)
			Check3 = ModuleGuard.Check
			Ok3, Result3 = pcall(Check3)
			if Ok3 and Result3 then
				State = 60
			else
				State = 59
			end
		elseif State == 56 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 57 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 58 then
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 53
			else
				State = 69
			end
		elseif State == 59 then
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 128
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				State = 84
			else
				State = 58
			end
		elseif State == 60 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 70
			else
				State = 69
			end
		elseif State == 61 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 37
			else
				State = 69
			end
		elseif State == 62 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 63 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 64 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 49
			else
				State = 69
			end
		elseif State == 65 then
			Check3 = ModuleGuard.Check
			Ok3, Result3 = pcall(Check3)
			if Ok3 and Result3 then
				State = 81
			else
				State = 59
			end
		elseif State == 66 then
			RestoreGuardedFieldsFn = RestoreGuardedFields
			Ok7, Result5 = pcall(RestoreGuardedFieldsFn)
			if Ok7 and Result5 then
				State = 68
			else
				State = 54
			end
		elseif State == 67 then
			ReportDetection(127, Ok and Result8)
			RestoreGuardedFieldsFn = RestoreGuardedFields
			Ok7, Result5 = pcall(RestoreGuardedFieldsFn)
			if Ok7 and Result5 then
				State = 71
			else
				State = 54
			end
		elseif State == 68 then
			ReportDetection(108, Ok7 and Result5)
			Check3 = ModuleGuard.Check
			Ok3, Result3 = pcall(Check3)
			if Ok3 and Result3 then
				State = 64
			else
				State = 59
			end
		elseif State == 69 then
			if IsStudio then
				IsTestCase8 = LocalPlayer:GetAttribute("FramePacingTest") == 109
			else
				IsTestCase8 = false
			end
			if IsTestCase8 then
				State = 34
			else
				State = 24
			end
		elseif State == 70 then
			ReportDetection(109, Ok4 and Result6)
			if BaitTriggeredLate then
				State = 75
			else
				State = 74
			end
		elseif State == 71 then
			ReportDetection(108, Ok7 and Result5)
			Check3 = ModuleGuard.Check
			Ok3, Result3 = pcall(Check3)
			if Ok3 and Result3 then
				State = 61
			else
				State = 59
			end
		elseif State == 72 then
			ReportDetection(108, Ok7 and Result5)
			Check3 = ModuleGuard.Check
			Ok3, Result3 = pcall(Check3)
			if Ok3 and Result3 then
				State = 80
			else
				State = 59
			end
		elseif State == 73 then
			ReportDetection(107, Ok8 and Result4)
			State = 41
		elseif State == 74 then
			if IsStudio then
				IsTestCase3 = LocalPlayer:GetAttribute("FramePacingTest") == 110
			else
				IsTestCase3 = false
			end
			if IsTestCase3 then
				ReportDetection(110, BaitMessageLate)
				CheckAdornmentsFn = CheckAdornments
				pcall(CheckAdornmentsFn)
				if FakeBodyTripped then
					ReportDetection(111, FakeBodyMessage)
					if IsStudio then
						IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
					else
						IsTestCase4 = false
					end
					if IsTestCase4 then
						ReportWarning(89, "test")
					end
					return
				end
			else
				CheckAdornmentsFn = CheckAdornments
				pcall(CheckAdornmentsFn)
				if FakeBodyTripped then
					ReportDetection(111, FakeBodyMessage)
					if IsStudio then
						IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
					else
						IsTestCase4 = false
					end
					if IsTestCase4 then
						ReportWarning(89, "test")
					end
					return
				end
			end
			State = 78
		elseif State == 75 then
			ReportDetection(110, BaitMessageLate)
			CheckAdornmentsFn = CheckAdornments
			pcall(CheckAdornmentsFn)
			if FakeBodyTripped then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
				return
			end
			State = 78
		elseif State == 76 then
			ReportDetection(106, Ok9 and Extra)
			State = 51
		elseif State == 77 then
			ReportDetection(105, Value2)
			if HeatFunctionLate then
				State = 28
			else
				State = 44
			end
		elseif State == 78 then
			if IsStudio then
				IsTestCase5 = LocalPlayer:GetAttribute("FramePacingTest") == 111
			else
				IsTestCase5 = false
			end
			if IsTestCase5 then
				ReportDetection(111, FakeBodyMessage)
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
			else
				if IsStudio then
					IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 89
				else
					IsTestCase4 = false
				end
				if IsTestCase4 then
					ReportWarning(89, "test")
				end
			end
			break
		elseif State == 79 then
			Value2 = CheckWatchedFunctions()
			if Value2 then
				State = 33
			else
				State = 25
			end
		elseif State == 80 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 40
			else
				State = 69
			end
		elseif State == 81 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 52
			else
				State = 69
			end
		elseif State == 82 then
			ReportDetection(103, DecoyCallInfo)
			State = 19
		elseif State == 83 then
			if DecoyCallInfo then
				State = 82
			else
				State = 13
			end
		elseif State == 84 then
			ReportDetection(128, Ok3 and Result3)
			if ModuleGuard.BodyWhy then
				ReportDetection(105, ModuleGuard.BodyWhy)
			end
			if #FirstLookNotes > 0 then
				ReportDetection(105, table.concat(FirstLookNotes, "; "))
			end
			RestoreConfigFieldsFn = RestoreConfigFields
			Ok4, Result6 = pcall(RestoreConfigFieldsFn)
			if Ok4 and Result6 then
				State = 39
			else
				State = 69
			end
		elseif State == 85 then
			ProxyAccessInfoRef = ProxyAccessInfo
			if not ProxyAccessInfoRef and next(ProxyTable) ~= nil then
				ProxyAccessInfoRef = "key " .. DescribeValue(next(ProxyTable)) .. " put straight into it (rawset)"
			end
			ReportDetection(102, ProxyAccessInfoRef)
			if DecoyCallInfo then
				State = 23
			else
				State = 13
			end
		elseif State == 86 then
			if ProxyAccessInfo or next(ProxyTable) ~= nil then
				State = 10
			else
				State = 7
			end
		else
			Value = CheckHiddenTables()
			if Value then
				State = 4
			else
				State = 1
			end
		end
	end
end
local LegacyMoverClasses = {
	BodyVelocity = true,
	BodyGyro = true,
	BodyPosition = true,
	BodyAngularVelocity = true,
	BodyForce = true,
	BodyThrust = true,
	RocketPropulsion = true
}
local ConstraintMoverClasses = {
	LinearVelocity = true,
	AlignPosition = true,
	AlignOrientation = true,
	AngularVelocity = true,
	VectorForce = true
}
local MoverProperties = {
	"Velocity",
	"MaxForce",
	"Force",
	"Position",
	"MaxTorque",
	"AngularVelocity"
}
local function DescribeMover(Mover)
	local Text = "a "
	local ClassName = Mover.ClassName
	local Text2 = " \""
	local Name = Mover.Name
	local Value = Text .. ClassName .. Text2 .. string.sub(Name, 1, 30) .. "\" was put into " .. DescribeValue(Mover.Parent)
	local List = {}
	for Index = 1, #MoverProperties do
		local function Run()
			return Mover[MoverProperties[Index]]
		end
		local Ok, Result = pcall(Run)
		if not Ok or typeof(Result) ~= "Vector3" then
			continue
		end
		List[#List + 1] = MoverProperties[Index] .. " " .. string.format("%.0f, %.0f, %.0f", Result.X, Result.Y, Result.Z)
	end
	if #List > 0 then
		Value = Value .. " (" .. table.concat(List, "; ") .. ")"
	end
	return Value
end
local WeakKeyMetatable2 = {
	__mode = "k"
}
local HookedCharacters = setmetatable({}, WeakKeyMetatable2)
local function CheckMouseSensitivity()
	local function Run()
		return UserInputService.MouseDeltaSensitivity
	end
	local Ok, Result = pcall(Run)
	if Ok and Result == 0 then
		if WarnedKeys[91] then
			return
		end
		WarnedKeys[91] = true
		QueueReport(("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(91) .. ": bad argument #2", nil, "w" .. tostring(91))
		return
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 91
		else
			IsTestCase = false
		end
		if IsTestCase then
			if WarnedKeys[91] then
				return
			end
			WarnedKeys[91] = true
			QueueReport(("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(91) .. ": bad argument #2", nil, "w" .. tostring(91))
		end
	end
end
local function HasContainerPathMarker(Text)
	for Index = 1, #ContainerPathMarkers do
		if not string.find(Text, ContainerPathMarkers[Index], 1, true) then
			continue
		end
		return true
	end
	return false
end
local function ReportErrorText(Message, Trace)
	if ErrorTextReports < 3 and type(Message) == "string" then
		if type(Trace) == "string" then
			Message = Message .. "\10" .. Trace
		end
		if not (HasContainerPathMarker(Message) or SeenErrorTexts[Message]) then
			SeenErrorTexts[Message] = true
			ErrorTextReports = ErrorTextReports + 1
			local ReportWarningFn = ReportWarning
			local Text = string.gsub(Message, "%s+", " ")
			local ErrorTextReportsRef = ErrorTextReports
			ReportWarningFn(94, string.sub(Text, 1, 200), "f" .. tostring(ErrorTextReportsRef))
		end
	end
end
local PrintMonitor = {
	Seen = nil,
	Sent = 0,
	Seen = {},
	Ok = {
		"[boot]",
		"[vfx]",
		"[GroupReward]",
		"[aimassist]",
		"[hitreg]",
		"[MoveSim]",
		"[TopbarPlus]",
		"[ProfileStore]"
	},
	Add = function(Text)
		if type(Text) == "string" and (Text ~= "" and PrintMonitor.Sent < 3) then
			for Index = 1, #PrintMonitor.Ok do
				local Count = #PrintMonitor.Ok[Index]
				if string.sub(Text, 1, Count) ~= PrintMonitor.Ok[Index] then
					continue
				end
				return
			end
			if string.find(Text, "Running TopbarPlus", 1, true) then
				return
			else
				local Text2 = string.gsub(Text, "%s+", " ")
				local Text3 = string.sub(Text2, 1, 140)
				if not PrintMonitor.Seen[Text3] then
					PrintMonitor.Seen[Text3] = true
					PrintMonitor.Sent = PrintMonitor.Sent + 1
					local ReportWarningFn = ReportWarning
					local Text4 = "p"
					local Sent = PrintMonitor.Sent
					ReportWarningFn(88, Text3, Text4 .. tostring(Sent))
				end
			end
		else
			return
		end
	end
}
local function ScanLogHistory()
	local function Run()
		return LogService:GetLogHistory()
	end
	local Ok, Result = pcall(Run)
	if Ok and type(Result) == "table" then
		local Value = LogHistoryCursor + 1
		for Index = #Result < LogHistoryCursor and 1 or Value, #Result do
			local Value2 = Result[Index]
			if type(Value2) ~= "table" then
				continue
			end
			InspectMessage(Value2.message, nil)
			if Value2.messageType ~= Enum.MessageType.MessageOutput then
				continue
			end
			PrintMonitor.Add(Value2.message)
		end
		LogHistoryCursor = #Result
	end
end
local function OnErrorMessage(Message, Trace)
	if not InspectMessage(Message, Trace) and Trace ~= nil then
		ReportErrorText(Message, Trace)
	end
end
local AdornmentClasses = {
	BoxHandleAdornment = true,
	SphereHandleAdornment = true,
	CylinderHandleAdornment = true,
	ConeHandleAdornment = true,
	LineHandleAdornment = true,
	WireframeHandleAdornment = true,
	ImageHandleAdornment = true
}
local CombatantAdornCounts = {}
local CombatantAdornReports = 0
local OutsideAdornCounts = {}
local OutsideAdornReports = 0
local function IsAlwaysOnTop(Adornment)
	local ClassName = Adornment.ClassName
	if ClassName == "Highlight" then
		local Enabled = Adornment.Enabled
		if Enabled then
			Enabled = Adornment.DepthMode == Enum.HighlightDepthMode.AlwaysOnTop
		end
		return Enabled
	end
	if AdornmentClasses[ClassName] then
		local Visible = Adornment.Visible
		if Visible then
			Visible = Adornment.AlwaysOnTop
		end
		return Visible
	end
	if ClassName ~= "BillboardGui" and ClassName ~= "SurfaceGui" then
		return false
	end
	local Enabled2 = Adornment.Enabled
	if Enabled2 then
		Enabled2 = Adornment.AlwaysOnTop
	end
	return Enabled2
end
local TrackedHighlights = {}
local function TrackDescendant(Descendant)
	local ClassName = Descendant.ClassName
	if ClassName == "Highlight" or AdornmentClasses[ClassName] then
		TrackedHighlights[Descendant] = true
	end
	if AdornmentClassSet[ClassName] then
		TrackedAdornments[Descendant] = true
	end
end
pcall(function()
	game.DescendantAdded:Connect(function(Descendant)
		local TrackDescendantFn = TrackDescendant
		pcall(TrackDescendantFn, Descendant)
	end)
end)
local function ScanForForeignAdornments(Root, Character, Tag)
	if OutsideAdornReports < 2 then
		local List = {}
		local Now = os.clock() + 0.0005
		local function Run(Root2, Recursive)
			if Root2 then
				local List2 = { Root2 }
				while #List2 > 0 do
					local Value = List2[#List2]
					List2[#List2] = nil
					local Children = Value:GetChildren()
					for Index = 1, #Children do
						local Value2 = Children[Index]
						local ClassName = Value2.ClassName
						if ClassName == "Highlight" or AdornmentClasses[ClassName] then
							local Value3 = List
							table.insert(Value3, Value2)
						end
						if not Recursive then
							continue
						end
						List2[#List2 + 1] = Value2
					end
					if Now >= os.clock() then
						break
					end
					task.wait()
					Now = os.clock() + 0.0005
				end
			end
		end
		Run(workspace.CurrentCamera, true)
		Run(workspace, false)
		Run(game:GetService("Lighting"), false)
		Run(game:GetService("ReplicatedStorage"), false)
		Run(LocalPlayer:FindFirstChildOfClass("PlayerGui"), true)
		for Item in TrackedHighlights do
			if Item.Parent == nil then
				TrackedHighlights[Item] = nil
			else
				table.insert(List, Item)
			end
		end
		local List3 = {}
		for Index2 = 1, #List do
			local Value4 = List[Index2]
			local IsAlwaysOnTopFn = IsAlwaysOnTop
			local Ok, Ok = pcall(IsAlwaysOnTopFn, Value4)
			if Ok then
				if Ok then
					Ok = Value4.Adornee
				end
			end
			if not Ok or (not Ok:IsDescendantOf(Root) or (Value4:IsDescendantOf(Root) or Value4:GetAttribute("uiLayer") == Tag)) then
				continue
			end
			while Ok and Ok.Parent ~= Root do
				Ok = Ok.Parent
			end
			if not Ok or Ok == Character then
				break
			end
			List3[Value4] = true
			local Value5 = (OutsideAdornCounts[Value4] or 0) + 1
			OutsideAdornCounts[Value4] = Value5
			if Value5 ~= 2 then
				break
			end
			OutsideAdornReports = OutsideAdornReports + 1
			local ReportWarningFn = ReportWarning
			local Text = "CombatantId"
			local Text2 = tostring(Ok:GetAttribute(Text))
			local Text3 = "/"
			local ClassName2 = Value4.ClassName
			local Text4 = "/@out "
			local Name = Value4.Name
			local Value6 = Text2 .. Text3 .. ClassName2 .. Text4 .. string.sub(Name, 1, 34)
			local OutsideAdornReportsRef = OutsideAdornReports
			ReportWarningFn(95, Value6, "o" .. tostring(OutsideAdornReportsRef))
		end
		for Item2 in OutsideAdornCounts do
			if List3[Item2] then
				continue
			end
			OutsideAdornCounts[Item2] = nil
		end
	end
end
local function CheckCombatantAdornments()
	local Combatants = workspace:FindFirstChild("Combatants")
	if Combatants then
		local Character = LocalPlayer.Character
		local ReplicatedFirst = game:GetService("ReplicatedFirst"):FindFirstChild("GuiTag")
		if ReplicatedFirst then
			ReplicatedFirst = ReplicatedFirst:GetAttribute("v")
		end
		if type(ReplicatedFirst) == "string" and (ReplicatedFirst ~= "" and (StartTime and os.clock() - StartTime >= 20)) then
			local ScanForForeignAdornmentsFn = ScanForForeignAdornments
			pcall(ScanForForeignAdornmentsFn, Combatants, Character, ReplicatedFirst)
		end
		if CombatantAdornReports < 2 then
			local Children = Combatants:GetChildren()
			local Now = os.clock() + 0.0005
			local List = {}
			for Index = 1, #Children do
				local Value = Children[Index]
				if Value == Character then
					continue
				end
				local Descendants = Value:GetDescendants()
				for Index2 = 1, #Descendants do
					local Value2 = Descendants[Index2]
					local IsAlwaysOnTopFn = IsAlwaysOnTop
					local Ok, Result = pcall(IsAlwaysOnTopFn, Value2)
					if not (Ok and Result) then
						continue
					end
					List[Value2] = true
					local Value3 = (CombatantAdornCounts[Value2] or 0) + 1
					CombatantAdornCounts[Value2] = Value3
					if Value3 ~= 2 then
						continue
					end
					CombatantAdornReports = CombatantAdornReports + 1
					local ReportWarningFn = ReportWarning
					local Text = "CombatantId"
					local Text2 = tostring(Value:GetAttribute(Text))
					local Text3 = "/"
					local ClassName = Value2.ClassName
					local Text4 = "/"
					local Name = Value2.Name
					local Value4 = Text2 .. Text3 .. ClassName .. Text4 .. string.sub(Name, 1, 40)
					local CombatantAdornReportsRef = CombatantAdornReports
					ReportWarningFn(95, Value4, "g" .. tostring(CombatantAdornReportsRef))
				end
				if Now >= os.clock() then
					break
				end
				task.wait()
				Now = os.clock() + 0.0005
			end
			for Item, Temp in CombatantAdornCounts do
				if List[Item] or Temp >= 2 then
					if List[Item] or Item.Parent then
						continue
					end
					CombatantAdornCounts[Item] = nil
				else
					CombatantAdornCounts[Item] = nil
				end
			end
		end
	else
		return
	end
end
local WeakKeyMetatable3 = {
	__mode = "k"
}
local SeenTools = setmetatable({}, WeakKeyMetatable3)
local ToolFound = false
local function FindForeignTool(Container, Label)
	if not Container then
		return false
	end
	local Children = Container:GetChildren()
	for Index = 1, #Children do
		local Value = Children[Index]
		local ClassName = Value.ClassName
		if ClassName ~= "Tool" and ClassName ~= "HopperBin" then
			continue
		end
		local Value2 = (SeenTools[Value] or 0) + 1
		SeenTools[Value] = Value2
		if Value2 < 2 then
			continue
		end
		ToolFound = true
		local ReportWarningFn = ReportWarning
		local Text = "/"
		local Text2 = "/"
		local Name = Value.Name
		ReportWarningFn(96, ClassName .. Text .. Label .. Text2 .. string.sub(Name, 1, 40), "t96")
		return true
	end
	return false
end
local function CheckForeignTools()
	if not ToolFound then
		if not FindForeignTool(LocalPlayer:FindFirstChildOfClass("Backpack"), "Backpack") then
			FindForeignTool(LocalPlayer.Character, "Character")
		end
	end
end
local KnownScreenGuis = {
	Arena = true,
	Visor = true,
	Toasts = true,
	Loading = true,
	Rejoining = true,
	AfkRejoin = true,
	HitFeedback = true,
	FriendTags = true,
	DeathCam = true,
	SpeedLines = true,
	VfxStyle = true,
	TouchLook = true,
	CreatorCrosshair = true,
	Cmdr = true,
	Freecam = true,
	TopbarStandard = true,
	TopbarStandardClipped = true,
	TopbarCentered = true,
	TopbarCenteredClipped = true,
	TouchGui = true,
	ContextActionGui = true,
	BubbleChat = true,
	Chat = true,
	Announcement = true
}
local ScreenGuiCounts = {}
local ScreenGuiReportIds = {}
local ScreenGuiReports = 0
local function CollectGuiText(Gui)
	local Descendants = Gui:GetDescendants()
	local List = {}
	local List2 = {}
	local Number = 0
	for Index = 1, #Descendants do
		if Index > 400 then
			break
		end
		local Value = Descendants[Index]
		local ClassName = Value.ClassName
		if ClassName ~= "TextLabel" and (ClassName ~= "TextButton" and ClassName ~= "TextBox") then
			continue
		end
		local Ok, Result = pcall(function()
			return Value.Text
		end)
		if not Ok or type(Result) ~= "string" then
			continue
		end
		local Text = string.lower(string.gsub(Result, "<[^>]*>", ""))
		local Text2 = string.gsub(Text, "[%c|;%(%)]", " ")
		local Text3 = string.gsub(Text2, "%s+", " ")
		local Text4 = string.gsub(Text3, "^ ", "")
		local Text5 = string.sub(Text4, 1, 40)
		if Text5 == "" or (Text5 == " " or List2[Text5]) then
			continue
		end
		List2[Text5] = true
		if Number + #Text5 + 1 > 150 then
			break
		end
		List[#List + 1] = Text5
		Number = Number + #Text5 + 1
	end
	return table.concat(List, ";")
end
local KnownLayerGuis = {
	Arena = true,
	Visor = true,
	Toasts = true,
	Loading = true,
	Rejoining = true,
	AfkRejoin = true,
	HitFeedback = true,
	FriendTags = true,
	DeathCam = true,
	SpeedLines = true,
	VfxStyle = true,
	TouchLook = true,
	CreatorCrosshair = true,
	Cmdr = true,
	CmdrEditBox = true,
	TopbarStandard = true,
	TopbarStandardClipped = true,
	TopbarCentered = true,
	TopbarCenteredClipped = true,
	__FADE_GUI__ = true,
	_FocusStrokeGui = true,
	ToolTipGui = true,
	StayOnScreenBillboards = true,
	Announcement = true
}
local LayerGuiCounts = {}
local LayerGuiReportIds = {}
local LayerGuiReports = 0
local function GetGuiTag()
	local ReplicatedFirst = game:GetService("ReplicatedFirst"):FindFirstChild("GuiTag")
	if ReplicatedFirst then
		ReplicatedFirst = ReplicatedFirst:GetAttribute("v")
	end
	if type(ReplicatedFirst) == "string" and ReplicatedFirst ~= "" then
		return ReplicatedFirst
	else
		return nil
	end
end
local function CheckLayerGui(Gui)
	local Value = GetGuiTag()
	if Value then
		if Gui:GetAttribute("uiLayer") == Value then
			LayerGuiCounts[Gui] = nil
			LayerGuiReportIds[Gui] = nil
			return
		else
			local Value2 = (LayerGuiCounts[Gui] or 0) + 1
			LayerGuiCounts[Gui] = Value2
			if Value2 == 2 and LayerGuiReports < 3 then
				LayerGuiReports = LayerGuiReports + 1
				LayerGuiReportIds[Gui] = LayerGuiReports
				local ReportWarningFn = ReportWarning
				local Name = Gui.Name
				local LayerGuiReportsRef = LayerGuiReports
				ReportWarningFn(99, string.sub(Name, 1, 40) .. "|1", "g" .. tostring(LayerGuiReportsRef))
			elseif Value2 == 10 and LayerGuiReportIds[Gui] then
				local ReportWarningFn2 = ReportWarning
				local Name2 = Gui.Name
				local Text = string.sub(Name2, 1, 40) .. "|2"
				local Text2 = "h"
				local Value3 = LayerGuiReportIds[Gui]
				ReportWarningFn2(99, Text, Text2 .. tostring(Value3))
			end
		end
	else
		return
	end
end
local function CheckPlayerGui()
	if StartTime and os.clock() - StartTime >= 20 then
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if PlayerGui then
			local Children = PlayerGui:GetChildren()
			for Index = 1, #Children do
				local Value = Children[Index]
				if Value.ClassName == "ScreenGui" and KnownLayerGuis[Value.Name] then
					local CheckLayerGuiFn = CheckLayerGui
					pcall(CheckLayerGuiFn, Value)
				end
				if Value.ClassName ~= "ScreenGui" or KnownScreenGuis[Value.Name] then
					continue
				end
				local Value2 = (ScreenGuiCounts[Value] or 0) + 1
				ScreenGuiCounts[Value] = Value2
				if Value2 == 2 and ScreenGuiReports < 3 then
					ScreenGuiReports = ScreenGuiReports + 1
					ScreenGuiReportIds[Value] = ScreenGuiReports
					local Name = Value.Name
					local Text = string.sub(Name, 1, 40)
					local ScreenGuiReportsRef = ScreenGuiReports
					ReportWarning(97, Text, "u" .. tostring(ScreenGuiReportsRef))
					local CollectGuiTextFn = CollectGuiText
					local Ok, Result = pcall(CollectGuiTextFn, Value)
					if not Ok or Result == "" then
						continue
					end
					local ScreenGuiReportsRef2 = ScreenGuiReports
					ReportWarning(98, Text .. "|" .. Result, "x" .. tostring(ScreenGuiReportsRef2))
				else
					if Value2 ~= 10 or not ScreenGuiReportIds[Value] then
						continue
					end
					local CollectGuiTextFn2 = CollectGuiText
					local Ok2, Result2 = pcall(CollectGuiTextFn2, Value)
					if not Ok2 or Result2 == "" then
						continue
					end
					local ReportWarningFn = ReportWarning
					local Name2 = Value.Name
					local Text2 = string.sub(Name2, 1, 40) .. "|" .. Result2
					local Text3 = "y"
					local Value3 = ScreenGuiReportIds[Value]
					ReportWarningFn(98, Text2, Text3 .. tostring(Value3))
				end
			end
			for Key in pairs(ScreenGuiCounts) do
				if Key.Parent == PlayerGui then
					continue
				end
				ScreenGuiCounts[Key] = nil
				ScreenGuiReportIds[Key] = nil
			end
			for Key2 in pairs(LayerGuiCounts) do
				if Key2.Parent == PlayerGui then
					continue
				end
				LayerGuiCounts[Key2] = nil
				LayerGuiReportIds[Key2] = nil
			end
		end
	else
		return
	end
end
local MoveSim = nil
local Config = nil
local StarterPlayer = game:GetService("StarterPlayer")
local function MatchesAny(Value, Allowed)
	for Index = 1, #Allowed do
		local Value2 = Allowed[Index]
		if type(Value2) ~= "number" then
			continue
		end
		local Value3 = Value - Allowed[Index]
		if math.abs(Value3) >= 0.02 then
			continue
		end
		return true
	end
	return false
end
local function LoadMovementModules()
	if not MoveSim then
		local function Run()
			return require(ReplicatedStorage.Shared.MoveSim)
		end
		local Ok, Result = pcall(Run)
		if Ok and type(Result) == "table" then
			MoveSim = Result
		end
	end
	if not Config then
		local function Run2()
			return require(ReplicatedStorage.Shared.Config)
		end
		local Ok2, Result2 = pcall(Run2)
		if Ok2 and type(Result2) == "table" then
			local Movement = Result2.Movement
			if type(Movement) == "table" then
				local Lobby = Result2.Lobby
				if type(Lobby) == "table" then
					Config = Result2
				end
			end
		end
	end
	return MoveSim, Config
end
local function IsWalkSpeedAllowed(Humanoid, Speed)
	if Speed <= 22 then
		return true
	end
	local Value, Value2 = LoadMovementModules()
	if Value and Value2 then
		local WalkSet = Value.walkSet
		if type(WalkSet) == "table" then
			local Authority = Value.authority
			if type(Authority) == "function" then
				local Authority2 = Value.authority
				local Ok, Result = pcall(Authority2)
				if not Ok or Result then
					return true
				end
				local Value3 = Value.walkSet[Humanoid]
				if type(Value3) == "number" then
					local Value4 = Speed - Value3
					if math.abs(Value4) < 0.02 then
						return true
					end
				end
				return MatchesAny(Speed, {
					StarterPlayer.CharacterWalkSpeed,
					16,
					Value2.Movement.RunSpeed,
					Value2.Lobby.WalkSpeed
				})
			end
		end
	end
	return true
end
local function IsJumpPowerAllowed(Power)
	if Power <= 55 then
		return true
	end
	local _, Temp = LoadMovementModules()
	return not Temp and true or MatchesAny(Power, {
		0,
		50,
		StarterPlayer.CharacterJumpPower,
		Temp.Movement.JumpPower,
		Temp.Lobby.JumpPower
	})
end
local function CheckHumanoid(Humanoid)
	if not Telemetry or (not Humanoid or (not Humanoid.Parent or Humanoid.Parent ~= LocalPlayer.Character)) then
		return
	end
	local JumpHeight, IsTestCase, IsTestCase2
	if IsWalkSpeedAllowed(Humanoid, Humanoid.WalkSpeed) then
		local IsTestCase3
		if IsStudio then
			IsTestCase3 = LocalPlayer:GetAttribute("FramePacingTest") == 115
		else
			IsTestCase3 = false
		end
		if IsTestCase3 then
			ReportDetection(115, "WalkSpeed " .. DescribeValue(Humanoid.WalkSpeed) .. " on their own Humanoid (neither the game's movement nor the server set it)")
			if IsJumpPowerAllowed(Humanoid.JumpPower) then
				JumpHeight = Humanoid.JumpHeight
				if JumpHeight <= 15 and true or MatchesAny(JumpHeight, { StarterPlayer.CharacterJumpHeight, 7.2 }) then
					if IsStudio then
						IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 116
					else
						IsTestCase = false
					end
					if IsTestCase then
						ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
						if Humanoid.HipHeight > 20 then
							ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
							return
						end
					elseif Humanoid.HipHeight > 20 then
						ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
						return
					end
				else
					ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
					if Humanoid.HipHeight > 20 then
						ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
						return
					end
				end
				if IsStudio then
					IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
				else
					IsTestCase2 = false
				end
				if IsTestCase2 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
				end
			else
				ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
				if Humanoid.HipHeight > 20 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
					return
				end
				if IsStudio then
					IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
				else
					IsTestCase2 = false
				end
				if IsTestCase2 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
				end
			end
		elseif IsJumpPowerAllowed(Humanoid.JumpPower) then
			JumpHeight = Humanoid.JumpHeight
			if JumpHeight <= 15 and true or MatchesAny(JumpHeight, { StarterPlayer.CharacterJumpHeight, 7.2 }) then
				if IsStudio then
					IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 116
				else
					IsTestCase = false
				end
				if IsTestCase then
					ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
					if Humanoid.HipHeight > 20 then
						ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
						return
					end
				elseif Humanoid.HipHeight > 20 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
					return
				end
			else
				ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
				if Humanoid.HipHeight > 20 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
					return
				end
			end
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
			end
		else
			ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
			if Humanoid.HipHeight > 20 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
				return
			end
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
			end
		end
	else
		ReportDetection(115, "WalkSpeed " .. DescribeValue(Humanoid.WalkSpeed) .. " on their own Humanoid (neither the game's movement nor the server set it)")
		if IsJumpPowerAllowed(Humanoid.JumpPower) then
			JumpHeight = Humanoid.JumpHeight
			if JumpHeight <= 15 and true or MatchesAny(JumpHeight, { StarterPlayer.CharacterJumpHeight, 7.2 }) then
				if IsStudio then
					IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 116
				else
					IsTestCase = false
				end
				if IsTestCase then
					ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
					if Humanoid.HipHeight > 20 then
						ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
						return
					end
				elseif Humanoid.HipHeight > 20 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
					return
				end
			else
				ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
				if Humanoid.HipHeight > 20 then
					ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
					return
				end
			end
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
			end
		else
			ReportDetection(116, "JumpPower " .. DescribeValue(Humanoid.JumpPower) .. ", JumpHeight " .. DescribeValue(Humanoid.JumpHeight) .. " on their own Humanoid")
			if Humanoid.HipHeight > 20 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
				return
			end
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 117
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportDetection(117, "HipHeight " .. DescribeValue(Humanoid.HipHeight) .. " on their own Humanoid (the biggest avatars get about 3)")
			end
		end
	end
end
local function CheckGravity()
	if not Telemetry then
		return
	end
	local Gravity = workspace.Gravity
	local Flag
	if Gravity >= 100 and Gravity <= 400 then
		Flag = true
	else
		local _, Temp = LoadMovementModules()
		Flag = not Temp and true or MatchesAny(Gravity, { 196.2, Temp.Movement.Gravity })
	end
	if Flag then
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 118
		else
			IsTestCase = false
		end
		if IsTestCase then
			ReportDetection(118, "workspace.Gravity " .. DescribeValue(workspace.Gravity) .. " (the game only uses 150 and 196.2)")
		end
	else
		ReportDetection(118, "workspace.Gravity " .. DescribeValue(workspace.Gravity) .. " (the game only uses 150 and 196.2)")
		return
	end
end
local WeakKeyMetatable4 = {
	__mode = "k"
}
local HookedHumanoids = setmetatable({}, WeakKeyMetatable4)
local HumanoidProperties = {
	"WalkSpeed",
	"JumpPower",
	"JumpHeight",
	"HipHeight"
}
local function HookHumanoid()
	local Character = LocalPlayer.Character
	if Character then
		Character = Character:FindFirstChildOfClass("Humanoid")
	end
	if Character and not HookedHumanoids[Character] then
		HookedHumanoids[Character] = true
		for Index = 1, #HumanoidProperties do
			Character:GetPropertyChangedSignal(HumanoidProperties[Index]):Connect(function()
				local CheckHumanoidFn = CheckHumanoid
				local Value = Character
				pcall(CheckHumanoidFn, Value)
			end)
		end
	end
end
local AnchorWatch = {
	n = 40,
	Window = 2,
	Flips = nil,
	Root = nil,
	Done = false,
	Watched = nil,
	Flips = {}
}
local WeakKeyMetatable5 = {
	__mode = "k"
}
AnchorWatch.Watched = setmetatable({}, WeakKeyMetatable5)
function AnchorWatch.On(Root)
	local AnchorWatchRef = AnchorWatch
	if AnchorWatchRef.Done then
		return
	end
	if Root ~= AnchorWatchRef.Root then
		AnchorWatchRef.Root = Root
		AnchorWatchRef.Flips = {}
	end
	local Now = os.clock()
	local Flips = AnchorWatchRef.Flips
	Flips[#Flips + 1] = Now
	while Flips[1] and Now - Flips[1] > AnchorWatchRef.Window do
		table.remove(Flips, 1)
	end
	local ReportDetectionFn, Count, Text, Text2, Window
	if #Flips >= AnchorWatchRef.n then
		AnchorWatchRef.Done = true
		ReportDetectionFn = ReportDetection
		Count = #Flips
		Text = tostring(Count)
		Text2 = "|"
		Window = AnchorWatchRef.Window
		ReportDetectionFn(131, Text .. Text2 .. tostring(Window))
		return
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 131
		else
			IsTestCase = false
		end
		if IsTestCase then
			AnchorWatchRef.Done = true
			ReportDetectionFn = ReportDetection
			Count = #Flips
			Text = tostring(Count)
			Text2 = "|"
			Window = AnchorWatchRef.Window
			ReportDetectionFn(131, Text .. Text2 .. tostring(Window))
		end
	end
end
function AnchorWatch.Watch()
	local Character = LocalPlayer.Character
	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end
	if Character and (Character:IsA("BasePart") and not AnchorWatch.Watched[Character]) then
		AnchorWatch.Watched[Character] = true
		Character:GetPropertyChangedSignal("Anchored"):Connect(function()
			local On = AnchorWatch.On
			local Value = Character
			pcall(On, Value)
		end)
	end
end
local CollectionService = game:GetService("CollectionService")
local AirStates = {
	[Enum.HumanoidStateType.Freefall] = true,
	[Enum.HumanoidStateType.Jumping] = true,
	[Enum.HumanoidStateType.PlatformStanding] = true,
	[Enum.HumanoidStateType.FallingDown] = true,
	[Enum.HumanoidStateType.Ragdoll] = true,
	[Enum.HumanoidStateType.Flying] = true,
	[Enum.HumanoidStateType.Swimming] = true,
	[Enum.HumanoidStateType.Seated] = true
}
local GroundStates = {
	[Enum.HumanoidStateType.Running] = true,
	[Enum.HumanoidStateType.RunningNoPhysics] = true
}
local AirMoveStates = {
	Climb = true,
	WallRun = true,
	Mantle = true,
	Vault = true
}
local PositionHistory = {}
local LastMoveKind = nil
local LastSampleTime = nil
local LastPosition = nil
local LastRoot = nil
local RiseStart = nil
local GroundRayParams = nil
local LastMoveState = nil
local MoveStateStart = 0
local function IsNearLadder(Point)
	local Value = CollectionService:GetTagged("Ladder")
	for Index = 1, #Value do
		local Value2 = Value[Index]
		local Value3 = nil
		local Value4 = nil
		local CFrame2, Size
		if Value2:IsA("BasePart") then
			CFrame2 = Value2.CFrame
			Size = Value2.Size
		elseif Value2:IsA("Model") then
			local Ok
			Ok, CFrame2, Size = pcall(function()
				return Value2:GetBoundingBox()
			end)
			if not Ok then
				Size = Value4
				CFrame2 = Value3
			end
		else
			Size = Value4
			CFrame2 = Value3
		end
		if not (CFrame2 and Size) then
			continue
		end
		local Value5 = CFrame2:PointToObjectSpace(Point)
		local X = Value5.X
		if math.abs(X) > Size.X / 2 + 6 then
			continue
		end
		local Y = Value5.Y
		if math.abs(Y) > Size.Y / 2 + 6 then
			continue
		end
		local Z = Value5.Z
		if math.abs(Z) > Size.Z / 2 + 6 then
			continue
		end
		return true
	end
	return false
end
local WallDirections = {
	Vector3.new(1, 0, 0),
	Vector3.new(-1, 0, 0),
	Vector3.new(0, 0, 1),
	Vector3.new(0, 0, -1),
	Vector3.new(0.7, 0, 0.7),
	Vector3.new(-0.7, 0, 0.7),
	Vector3.new(0.7, 0, -0.7),
	Vector3.new(-0.7, 0, -0.7)
}
local function IsNearWall(Character, Root)
	if not GroundRayParams then
		GroundRayParams = RaycastParams.new()
		GroundRayParams.FilterType = Enum.RaycastFilterType.Exclude
		GroundRayParams.RespectCanCollide = true
	end
	GroundRayParams.FilterDescendantsInstances = { Character }
	local GroundRayParamsRef = GroundRayParams
	for Index = 1, #WallDirections do
		if not workspace:Raycast(Root.Position, WallDirections[Index] * 5, GroundRayParamsRef) then
			continue
		end
		return true
	end
	return false
end
local function IsMoveExplained(Character, Root, MoveState, Now)
	if MoveState ~= LastMoveState then
		LastMoveState = MoveState
		MoveStateStart = Now
	end
	local Value = Now - MoveStateStart
	if MoveState == "Climb" then
		local Value2
		if Value < 10 then
			Value2 = IsNearLadder(Root.Position)
		else
			Value2 = false
		end
		return Value2
	elseif MoveState == "WallRun" then
		local Value3
		if Value < 1.6 then
			Value3 = IsNearWall(Character, Root)
		else
			Value3 = false
		end
		return Value3
	elseif MoveState == "Mantle" or MoveState == "Vault" then
		return Value < 1.5
	else
		return false
	end
end
local function ClassifyMove(Character, Humanoid, Root, Now)
	local Value = Humanoid:GetState()
	local MoveSimA = Character:FindFirstChild("MoveSimA")
	local MvSt
	if MoveSimA then
		MvSt = MoveSimA:GetAttribute("mvSt") or "Ground"
		if IsMoveExplained(Character, Root, MvSt, Now) then
			return nil
		end
	else
		MvSt = nil
	end
	local Value2 = AirStates[Value]
	if not Value2 then
		if MoveSimA == nil then
			Value2 = false
		else
			Value2 = Value == Enum.HumanoidStateType.Climbing
		end
	end
	if Value2 and (MvSt == nil or (MvSt == "Air" or AirMoveStates[MvSt])) then
		return "air"
	elseif GroundStates[Value] and (MvSt == nil or (MvSt == "Ground" or MvSt == "Slide")) then
		return "ground"
	else
		return nil
	end
end
local JumpEvents = {}
local UnexplainedJumps = {}
local TeleportEvents = {}
local AnchoredSteps = {}
local WeakKeyMetatable6 = {
	__mode = "k"
}
local HookedTeleportCharacters = setmetatable({}, WeakKeyMetatable6)
local function TrackTeleports(Character)
	if Character and not HookedTeleportCharacters[Character] then
		HookedTeleportCharacters[Character] = true
		TeleportEvents[#TeleportEvents + 1] = { os.clock(), nil }
		Character:GetAttributeChangedSignal("Mv"):Connect(function()
			local MvAt = Character:GetAttribute("MvAt")
			if typeof(MvAt) == "Vector3" then
				TeleportEvents[#TeleportEvents + 1] = { os.clock(), MvAt }
			end
		end)
		Character:GetAttributeChangedSignal("PlacedN"):Connect(function()
			local PlacedAt = Character:GetAttribute("PlacedAt")
			if typeof(PlacedAt) == "Vector3" then
				TeleportEvents[#TeleportEvents + 1] = { os.clock(), PlacedAt }
			end
		end)
		Character.AncestryChanged:Connect(function()
			TeleportEvents[#TeleportEvents + 1] = { os.clock(), nil }
		end)
	end
end
local function IsTeleportExplained(Time, Position)
	for Index = #TeleportEvents, 1, -1 do
		local Value = TeleportEvents[Index]
		if Value[2] then
			if Value[1] < Time - 3 or (Value[1] > Time + 2 or (not Position or (Position - Value[2]).Magnitude > 4)) then
				continue
			end
			return true
		else
			if Value[1] < Time - 2 or Value[1] > Time + 0.5 then
				continue
			end
			return true
		end
	end
	if MoveSim then
		local JumpAt = MoveSim.jumpAt
		if type(JumpAt) == "number" then
			local Value2 = MoveSim.jumpAt - Time
			if math.abs(Value2) <= 0.3 then
				return true
			end
		end
	end
	return false
end
local BiggestJump = 0
local function CheckJumps(Now)
	while JumpEvents[1] and Now - JumpEvents[1][1] > 2.2 do
		local Value = table.remove(JumpEvents, 1)
		if IsTeleportExplained(Value[1], Value[2]) then
			continue
		end
		UnexplainedJumps[#UnexplainedJumps + 1] = Value[1]
		if not Value[3] or BiggestJump >= Value[3] then
			continue
		end
		BiggestJump = Value[3]
	end
	while UnexplainedJumps[1] and Now - UnexplainedJumps[1] > 20 do
		table.remove(UnexplainedJumps, 1)
	end
	while TeleportEvents[1] and Now - TeleportEvents[1][1] > 30 do
		table.remove(TeleportEvents, 1)
	end
	local ReportDetectionFn, Count, Text, Text2, Value2, Number
	if #UnexplainedJumps >= 5 then
		ReportDetectionFn = ReportDetection
		Count = #UnexplainedJumps
		Text = tostring(Count)
		Text2 = " one-frame jumps of 25+ studs within 20 s in a match that no game move explains (biggest "
		Value2 = BiggestJump + 0.5
		Number = math.floor(Value2)
		ReportDetectionFn(121, Text .. Text2 .. tostring(Number) .. " studs)")
		return
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 121
		else
			IsTestCase = false
		end
		if IsTestCase then
			ReportDetectionFn = ReportDetection
			Count = #UnexplainedJumps
			Text = tostring(Count)
			Text2 = " one-frame jumps of 25+ studs within 20 s in a match that no game move explains (biggest "
			Value2 = BiggestJump + 0.5
			Number = math.floor(Value2)
			ReportDetectionFn(121, Text .. Text2 .. tostring(Number) .. " studs)")
		end
	end
end
local function CheckAnchoredMovement(Now, IsAnchored)
	if not IsAnchored then
		AnchoredSteps = {}
		return
	end
	while AnchoredSteps[1] and Now - AnchoredSteps[1][1] > 2 do
		table.remove(AnchoredSteps, 1)
	end
	local Number = 0
	for Index = 1, #AnchoredSteps do
		Number = Number + AnchoredSteps[Index][2]
	end
	if Number >= 20 and not IsTeleportExplained(Now, nil) then
		ReportDetection(122, string.format("moved %.0f studs in 2 s in small steps with the body anchored, in a match (the game anchors a body only to hold it still)", Number))
		return
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 122
		else
			IsTestCase = false
		end
		if IsTestCase then
			ReportDetection(122, string.format("moved %.0f studs in 2 s in small steps with the body anchored, in a match (the game anchors a body only to hold it still)", Number))
		end
	end
end
local function CheckMovement()
	if Telemetry then
		local Now = os.clock()
		local Character = LocalPlayer.Character
		local Humanoid
		if Character then
			Humanoid = Character:FindFirstChildOfClass("Humanoid")
		else
			Humanoid = Character
		end
		local HumanoidRootPart
		if Character then
			HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		else
			HumanoidRootPart = Character
		end
		local TrackTeleportsFn = TrackTeleports
		pcall(TrackTeleportsFn, Character)
		local Value = nil
		local Position, Flag, Anchored
		if Humanoid and (HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and (Humanoid.Health > 0 and HumanoidRootPart:IsDescendantOf(workspace)))) then
			Position = HumanoidRootPart.Position
			local Combatants = workspace:FindFirstChild("Combatants")
			if Combatants == nil then
				Flag = false
			else
				Flag = Character.Parent == Combatants
			end
			Anchored = HumanoidRootPart.Anchored
			if not Anchored then
				Value = ClassifyMove(Character, Humanoid, HumanoidRootPart, Now)
			end
		else
			Position = nil
			Flag = false
			Anchored = false
		end
		local Magnitude
		if Position and (LastPosition and (LastSampleTime and (LastRoot == HumanoidRootPart and Now - LastSampleTime <= 0.5))) then
			Magnitude = (Position - LastPosition).Magnitude
		else
			Magnitude = nil
		end
		if Magnitude and (Magnitude > 25 and Flag) then
			JumpEvents[#JumpEvents + 1] = { Now, Position, Magnitude }
		end
		if Anchored and (Flag and (Magnitude and (Magnitude > 0.05 and Magnitude < 12))) then
			AnchoredSteps[#AnchoredSteps + 1] = { Now, Magnitude }
		end
		CheckJumps(Now)
		CheckAnchoredMovement(Now, Anchored and Flag)
		if Value == nil or (Value ~= LastMoveKind or (Magnitude == nil or Magnitude > 25)) then
			PositionHistory = {}
			LastMoveKind = Value
			RiseStart = nil
		end
		local Value2, Y
		if Magnitude and #PositionHistory > 0 then
			Value2 = Now - LastSampleTime
			Y = LastPosition.Y
		else
			Y = nil
			Value2 = 0
		end
		LastSampleTime = Now
		LastPosition = Position
		LastRoot = HumanoidRootPart
		if Value ~= nil then
			PositionHistory[#PositionHistory + 1] = { Now, Position }
			while #PositionHistory > 2 and Now - PositionHistory[1][1] > 3.3 do
				table.remove(PositionHistory, 1)
			end
			if Value == "air" then
				if Y and (Value2 > 0 and (Position.Y - Y) / Value2 >= 1) then
					if not RiseStart then
						RiseStart = { Now, Position.Y }
					end
					if Now - RiseStart[1] >= 1.2 and Position.Y - RiseStart[2] >= 6 then
						local Value3 = RiseStart[1] + 0.25
						for Index = #PositionHistory, 1, -1 do
							if PositionHistory[Index][1] > Value3 then
								continue
							end
							Value4 = PositionHistory[Index]
						end
						local Value4 = nil
						local Value5 = Now - 0.25
						for Index2 = #PositionHistory, 1, -1 do
							if PositionHistory[Index2][1] > Value5 then
								continue
							end
							Value6 = PositionHistory[Index2]
						end
						local Value6 = nil
						if Value4 and Value6 then
							local Value7 = Value4[1] - 0.25
							for Index3 = #PositionHistory, 1, -1 do
								if PositionHistory[Index3][1] > Value7 then
									continue
								end
								Value8 = PositionHistory[Index3]
							end
							local Value8 = nil
							local Value9 = Value8 or PositionHistory[1]
							local Y2 = Value4[2].Y - Value9[2].Y
							local Value10 = Value4[1] - Value9[1]
							local Value11 = Y2 / math.max(Value10, 0.05)
							local Y3 = Position.Y - Value6[2].Y
							local Value12 = Now - Value6[1]
							local Value13 = Y3 / math.max(Value12, 0.05) - Value11
							local Value14 = Value6[1] - Value4[1]
							local Value15 = Value13 / math.max(Value14, 0.5)
							if Value15 >= -40 then
								ReportDetection(112, string.format("rose %.1f studs for %.1f s in the air, slowing by only %.0f studs/s^2 (gravity slows a real jump by about 150)", Position.Y - RiseStart[2], Now - RiseStart[1], -Value15))
							end
						end
					end
				else
					RiseStart = nil
				end
				local Value16 = Now - 1.3
				for Index4 = #PositionHistory, 1, -1 do
					if PositionHistory[Index4][1] > Value16 then
						continue
					end
					Value17 = PositionHistory[Index4]
				end
				local Value17 = nil
				if Value17 and Now - PositionHistory[1][1] >= 1.3 then
					local Y4 = Value17[2].Y
					local Flag2 = true
					for Index5 = 1, #PositionHistory do
						if PositionHistory[Index5][1] < Value17[1] then
							continue
						end
						local Value18 = PositionHistory[Index5][2].Y - Y4
						if math.abs(Value18) <= 6 then
							continue
						end
						Flag2 = false
					end
					if Flag2 then
						local Value19 = Position - Value17[2]
						local X = Value19.X
						local Z = Value19.Z
						if Vector3.new(X, 0, Z).Magnitude >= 35 then
							local Value20 = workspace
							local Value21 = CFrame.new(HumanoidRootPart.Position)
							local Value22 = Vector3.new(3, 1, 3)
							local Value23 = Vector3.new(0, -10, 0)
							if not GroundRayParams then
								GroundRayParams = RaycastParams.new()
								GroundRayParams.FilterType = Enum.RaycastFilterType.Exclude
								GroundRayParams.RespectCanCollide = true
							end
							GroundRayParams.FilterDescendantsInstances = { Character }
							if Value20:Blockcast(Value21, Value22, Value23, GroundRayParams) == nil then
								local ReportDetectionFn = ReportDetection
								local Format = string.format
								local Text = "%.1f s in the air within 6 studs of the same height, %.0f studs across, nothing under the body"
								local Value24 = Now - Value17[1]
								local Value25 = Position - Value17[2]
								local X2 = Value25.X
								local Z2 = Value25.Z
								ReportDetectionFn(113, Format(Text, Value24, Vector3.new(X2, 0, Z2).Magnitude))
							end
						end
					end
				end
			else
				local Value26 = Now - 1
				for Index6 = #PositionHistory, 1, -1 do
					if PositionHistory[Index6][1] > Value26 then
						continue
					end
					Value27 = PositionHistory[Index6]
				end
				local Value27 = nil
				if Value27 and Now - PositionHistory[1][1] >= 1 then
					local Value28 = Position - Value27[2]
					local X3 = Value28.X
					local Z3 = Value28.Z
					if Vector3.new(X3, 0, Z3).Magnitude >= 80 then
						local ReportDetectionFn2 = ReportDetection
						local Format2 = string.format
						local Text2 = "%.0f studs along the ground in %.1f s (the fastest real move, a slide, is about 40 studs a second)"
						local Value29 = Position - Value27[2]
						local X4 = Value29.X
						local Z4 = Value29.Z
						ReportDetectionFn2(114, Format2(Text2, Vector3.new(X4, 0, Z4).Magnitude, Now - Value27[1]))
					end
				end
			end
			local IsTestCase
			if IsStudio then
				IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 112
			else
				IsTestCase = false
			end
			if IsTestCase then
				ReportDetection(112)
			end
			local IsTestCase2
			if IsStudio then
				IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 113
			else
				IsTestCase2 = false
			end
			if IsTestCase2 then
				ReportDetection(113)
			end
			local IsTestCase3
			if IsStudio then
				IsTestCase3 = LocalPlayer:GetAttribute("FramePacingTest") == 114
			else
				IsTestCase3 = false
			end
			if IsTestCase3 then
				ReportDetection(114)
			end
		end
	else
		return
	end
end
local HashSalt = "J5vdNxSxcRmjj0LoQPRviT8d"
local LastIntegritySend = 0
local function HashString(Value)
	local Value2 = HashSalt .. tostring(Value) .. HashSalt
	local Number = 2166136261
	for _ = 1, 2 do
		for Index = 1, #Value2 do
			local Byte = string.byte
			local Value3 = bit32.bxor(Number, Byte(Value2, Index))
			local Value4 = Value3 % 65536
			Number = ((Value3 - Value4) / 65536 * 16777619 % 65536 * 65536 + Value4 * 16777619) % 4294967296
		end
	end
	return Number
end
local function SendIntegrity()
	if Telemetry then
		local Now = os.clock()
		if Now - LastIntegritySend < 9 then
			return
		else
			local SyncSeed = LocalPlayer:GetAttribute("SyncSeed")
			if type(SyncSeed) == "number" then
				LastIntegritySend = Now
				local IsTestCase
				if IsStudio then
					IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 119
				else
					IsTestCase = false
				end
				if not IsTestCase then
					ReportState.Turn = ReportState.Turn + 1
					local Value = nil
					local ReportStateRef = ReportState
					if getmetatable(ReportStateRef) == nil then
						local Soft = ReportState.Soft
						if getmetatable(Soft) == nil then
							local List = {}
							if ReportState.Beat then
								List[1] = ReportState.Beat
							end
							for Index = 1, #ReportState.Codes do
								if ReportState.Codes[Index] == ReportState.Beat then
									continue
								end
								List[#List + 1] = ReportState.Codes[Index]
							end
							if Telemetry and Telemetry.flags then
								local Flags = Telemetry.flags
								local Ok, Result = pcall(Flags)
								if Ok and type(Result) == "table" then
									for Index2 = 1, #Result do
										local Value2 = Result[Index2]
										if type(Value2) ~= "number" or ReportState[Value2] then
											continue
										end
										List[#List + 1] = Value2
									end
								end
							end
							if #List > 0 then
								Value = List[ReportState.Turn % #List + 1]
							end
						else
							Value = 101
						end
					else
						Value = 101
					end
					local Text = tostring(SyncSeed)
					if Value ~= nil then
						Text = Text .. "|" .. tostring(Value)
					end
					local List2 = {
						b = HashString(Text)
					}
					local Lines = ReportState.Lines
					if #Lines > 0 then
						local Value3 = Lines[ReportState.Turn % #Lines + 1]
						List2.l = Value3
						local B = List2.b
						local Value4 = HashString(tostring(SyncSeed) .. "#" .. Value3)
						List2.b = bit32.bxor(B, Value4)
					end
					if not NetworkCacheLate then
						NetworkCacheLate = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Network"))
					end
					NetworkCacheLate.Telemetry:FireServer("integrity", List2)
				end
			else
				return
			end
		end
	else
		return
	end
end
local function RunSweep()
	local Now = os.clock()
	if Now - LastSweepTime < 3.5 then
		return
	end
	LastSweepTime = Now
	local CheckNamecallHooksFn = CheckNamecallHooks
	pcall(CheckNamecallHooksFn)
	local RunTamperChecksFn = RunTamperChecks
	pcall(RunTamperChecksFn)
	local SendIntegrityFn = SendIntegrity
	pcall(SendIntegrityFn)
	local HookHumanoidFn = HookHumanoid
	pcall(HookHumanoidFn)
	local function Run()
		local Character = LocalPlayer.Character
		local CheckHumanoidFn = CheckHumanoid
		if Character then
			Character = Character:FindFirstChildOfClass("Humanoid")
		end
		CheckHumanoidFn(Character)
	end
	pcall(Run)
	local CheckGravityFn = CheckGravity
	pcall(CheckGravityFn)
	local function Run2()
		return UserInputService.MouseDeltaSensitivity
	end
	local Ok, Result = pcall(Run2)
	if Ok and Result == 0 then
		if not WarnedKeys[91] then
			WarnedKeys[91] = true
			QueueReport(("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(91) .. ": bad argument #2", nil, "w" .. tostring(91))
		end
	else
		local IsTestCase
		if IsStudio then
			IsTestCase = LocalPlayer:GetAttribute("FramePacingTest") == 91
		else
			IsTestCase = false
		end
		if IsTestCase then
			if not WarnedKeys[91] then
				WarnedKeys[91] = true
				QueueReport(("Players." .. LocalPlayer.Name .. ".PlayerScripts.Client." .. DecoyScriptNames[math.random(1, #DecoyScriptNames)]) .. ":" .. tostring(91) .. ": bad argument #2", nil, "w" .. tostring(91))
			end
		end
	end
	local IsTestCase2
	if IsStudio then
		IsTestCase2 = LocalPlayer:GetAttribute("FramePacingTest") == 92
	else
		IsTestCase2 = false
	end
	if IsTestCase2 then
		ReportWarning(92, "test")
	end
	local IsTestCase3
	if IsStudio then
		IsTestCase3 = LocalPlayer:GetAttribute("FramePacingTest") == 93
	else
		IsTestCase3 = false
	end
	if IsTestCase3 then
		ReportDetection(93)
	end
	local CheckCombatantAdornmentsFn = CheckCombatantAdornments
	pcall(CheckCombatantAdornmentsFn)
	local CheckForeignToolsFn = CheckForeignTools
	pcall(CheckForeignToolsFn)
	local CheckPlayerGuiFn = CheckPlayerGui
	pcall(CheckPlayerGuiFn)
	local IsTestCase4
	if IsStudio then
		IsTestCase4 = LocalPlayer:GetAttribute("FramePacingTest") == 94
	else
		IsTestCase4 = false
	end
	if IsTestCase4 then
		ReportWarning(94, "test", "t")
	end
	if StartTime then
		if not Telemetry and Now - StartTime > 2 then
			local function Run3()
				local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
				if PlayerScripts then
					PlayerScripts = PlayerScripts:FindFirstChild("Client")
				end
				if PlayerScripts then
					PlayerScripts = PlayerScripts:FindFirstChild("Telemetry")
				end
				if PlayerScripts then
					PlayerScripts = require(PlayerScripts)
				end
				return PlayerScripts
			end
			local Ok2, Result2 = pcall(Run3)
			if Ok2 and (type(Result2) == "table" and (Result2.push and Result2.attach)) then
				Telemetry = Result2
				LastTelemetryTime = Now
				local Attach = Result2.attach
				local RunSweepFn = RunSweep
				local OnErrorMessageFn = OnErrorMessage
				pcall(Attach, RunSweepFn, OnErrorMessageFn)
			end
		end
	else
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		if PlayerGui and PlayerGui:FindFirstChild("Arena") then
			StartTime = Now
		end
	end
	if Telemetry then
		local Cycles = Telemetry.cycles
		local Ok3, Result3 = pcall(Cycles)
		if Ok3 and Result3 ~= LastCycleValue then
			LastCycleValue = Result3
			LastTelemetryTime = Now
		end
		local FlushPendingReportsFn = FlushPendingReports
		pcall(FlushPendingReportsFn)
	elseif StartTime then
		local FlushPendingReportsFn2 = FlushPendingReports
		pcall(FlushPendingReportsFn2)
	end
	if StartTime and (not ModuleScanDone and Now - StartTime > 10) then
		ModuleScanDone = true
		local RegisterAllModulesFn = RegisterAllModules
		pcall(RegisterAllModulesFn)
	end
	if StartTime and (not ModuleGuard.Done and Now - StartTime > 14) then
		ModuleGuard.Done = true
		task.spawn(function()
			local Guard = ModuleGuard.Guard
			pcall(Guard)
		end)
	end
	if StartTime and (not FakeBodiesSpawned and Now - StartTime > 12) then
		FakeBodiesSpawned = true
		local SpawnFakeBodiesFn = SpawnFakeBodies
		pcall(SpawnFakeBodiesFn)
	end
	SweepCount = SweepCount + 1
	if SweepCount % 4 == 0 then
		ScanLogHistory()
	end
end
ScriptContext.Error:Connect(OnErrorMessage)
LogService.MessageOut:Connect(function(Message, MessageType)
	local _ = not InspectMessage(Message, nil)
	if MessageType == Enum.MessageType.MessageOutput then
		PrintMonitor.Add(Message)
	end
end)
pcall(function()
	UserInputService:GetPropertyChangedSignal("MouseDeltaSensitivity"):Connect(CheckMouseSensitivity)
end);
(function(Character)
	if Character and not HookedCharacters[Character] then
		HookedCharacters[Character] = true
		Character.DescendantAdded:Connect(function(Descendant)
			if LegacyMoverClasses[Descendant.ClassName] then
				task.defer(function()
					local ReportDetectionFn = ReportDetection
					local Value = DescribeMover(Descendant)
					pcall(ReportDetectionFn, 93, Value)
				end)
			elseif ConstraintMoverClasses[Descendant.ClassName] then
				ReportWarning(92, Descendant.ClassName)
			end
		end)
	end
end)(LocalPlayer.Character)
LocalPlayer:GetPropertyChangedSignal("Character"):Connect(function()
	local Character2 = LocalPlayer.Character
	if Character2 then
		if HookedCharacters[Character2] then
			return
		end
		HookedCharacters[Character2] = true
		Character2.DescendantAdded:Connect(function(Descendant2)
			if LegacyMoverClasses[Descendant2.ClassName] then
				task.defer(function()
					local ReportDetectionFn2 = ReportDetection
					local Value2 = DescribeMover(Descendant2)
					pcall(ReportDetectionFn2, 93, Value2)
				end)
			elseif ConstraintMoverClasses[Descendant2.ClassName] then
				ReportWarning(92, Descendant2.ClassName)
			end
		end)
	end
end)
pcall(function()
	workspace:GetPropertyChangedSignal("Gravity"):Connect(function()
		local CheckGravityFn = CheckGravity
		pcall(CheckGravityFn)
	end)
end)
local NextMovementCheck = 0
RunService.Heartbeat:Connect(function()
	local Now = os.clock()
	if NextMovementCheck <= Now then
		NextMovementCheck = Now + 0.05
		local CheckMovementFn = CheckMovement
		pcall(CheckMovementFn)
	end
	local HookHumanoidFn = HookHumanoid
	pcall(HookHumanoidFn)
	local Watch = AnchorWatch.Watch
	pcall(Watch)
end)
task.spawn(function()
	task.wait(8 + math.random() * 3)
	while true do
		local RunSweepFn = RunSweep
		pcall(RunSweepFn)
		task.wait(4)
	end
end)
return true