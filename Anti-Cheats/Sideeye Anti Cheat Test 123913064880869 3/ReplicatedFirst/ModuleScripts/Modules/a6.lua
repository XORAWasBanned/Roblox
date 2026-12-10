-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.a6
-- Environment globals, console error signature, and suspicious service monitor

local LogService = game:GetService("LogService")
local ScriptContext = game:GetService("ScriptContext")
local Shared = require(script.Parent.Parent.Shared.u5)

local EnvMonitor = {}

function EnvMonitor.scan(findings: { any }, config: any)
	local envCfg = config.Detections.EnvironmentScan
	if not (envCfg and envCfg.Enabled) then
		return
	end

	local hasFenv, fenv = pcall(getfenv, 0)

	for idx, key in ipairs(envCfg.Keys) do
		local found = rawget(_G, key) ~= nil or rawget(shared, key) ~= nil
		if not found and hasFenv and type(fenv) == "table" then
			local ok, val = pcall(function()
				return fenv[key]
			end)
			if ok and val ~= nil then
				found = true
			end
		end

		if found then
			table.insert(findings, { Shared.CODES.ENV, idx })
		end
	end
end

local function matchConsoleSignature(text: any): (number?, string?)
	if type(text) ~= "string" then
		return nil, nil
	end

	local coreGuiRef = string.match(text, "^(CoreGui%.%d+)%.")
		or string.match(text, "[%s'%[%]](CoreGui%.%d+)%.")
	if not coreGuiRef then
		return nil, nil
	end

	if string.find(text, coreGuiRef .. ".Loadstring", 1, true)
		or string.find(text, coreGuiRef .. ".loadstring", 1, true)
	then
		return 2, coreGuiRef
	end

	return 1, coreGuiRef
end

local function extractErrorExcerpt(history: { { msg: string, kind: Enum.MessageType } }): string
	local startIdx = 1
	for i = #history, 1, -1 do
		if history[i].kind == Enum.MessageType.MessageError then
			startIdx = i
		end
	end

	local lines = {}
	for i = startIdx, #history do
		table.insert(lines, history[i].msg)
	end
	return table.concat(lines, "\n")
end

local function watchConsole(report: (number, number, string?, string?) -> ())
	local recentLogs = {}
	local reportedRefs = {}

	local function sendReport(subCode: number, refName: string, detail: string)
		report(Shared.CODES.CON, subCode, string.sub(detail, 1, Shared.EXTRA_MAX), "CON:" .. refName)
	end

	local function onLogLine(msg: any, msgType: Enum.MessageType)
		if type(msg) ~= "string" then
			return
		end

		table.insert(recentLogs, { msg = msg, kind = msgType })
		if #recentLogs > 24 then
			table.remove(recentLogs, 1)
		end

		local subCode, refName = matchConsoleSignature(msg)
		if subCode and refName and not reportedRefs[refName] then
			reportedRefs[refName] = true
			task.delay(0.35, function()
				local excerpt = extractErrorExcerpt(recentLogs)
				if not string.find(excerpt, refName, 1, true) then
					excerpt = msg
				end
				sendReport(subCode, refName, excerpt)
			end)
		end
	end

	pcall(function()
		for _, entry in ipairs(LogService:GetLogHistory()) do
			onLogLine(entry.message, entry.messageType)
		end
	end)

	pcall(function()
		LogService.MessageOut:Connect(onLogLine)
	end)

	pcall(function()
		ScriptContext.Error:Connect(function(message, stackTrace)
			local combined = tostring(message) .. "\n" .. tostring(stackTrace or "")
			local subCode, refName = matchConsoleSignature(combined)
			if subCode and refName and not reportedRefs[refName] then
				reportedRefs[refName] = true
				sendReport(subCode, refName, combined)
			end
		end)
	end)
end

local function safeClassName(inst: Instance): string?
	local ok, className = pcall(function()
		return inst.ClassName
	end)
	return (ok and className) or nil
end

function EnvMonitor.watch(report: (number, number, string?, string?) -> (), config: any)
	local detections = config.Detections
	local serviceIndexMap = {}
	for idx, svc in ipairs(config.Services) do
		serviceIndexMap[svc.Name] = idx
	end

	local saveInstanceEnabled = detections.SaveInstance and detections.SaveInstance.Enabled
	local execServiceEnabled = detections.ExecutorService and detections.ExecutorService.Enabled

	local churnCount = 0
	local churnWindowStart = os.clock()

	local SAVE_INSTANCE_GLOBALS = {
		"saveinstance",
		"save_instance",
		"saveplace",
		"SaveInstance",
		"saveInstance",
		"syn.saveinstance",
	}

	local function checkSaveInstanceGlobals(): boolean
		if not saveInstanceEnabled then
			return false
		end

		for _, globalName in ipairs(SAVE_INSTANCE_GLOBALS) do
			if rawget(_G, globalName) ~= nil or rawget(shared, globalName) ~= nil then
				report(Shared.CODES.SVC, 1, globalName)
				return true
			end

			local ok, fenv = pcall(getfenv, 0)
			if ok and type(fenv) == "table" and rawget(fenv, globalName) ~= nil then
				report(Shared.CODES.SVC, 1, globalName)
				return true
			end
		end

		return false
	end

	if saveInstanceEnabled then
		task.spawn(function()
			while true do
				checkSaveInstanceGlobals()
				task.wait(2.5)
			end
		end)
	end

	local function onDataModelChildChanged(child: Instance)
		local className = safeClassName(child)
		if not className then
			return
		end

		if saveInstanceEnabled and (className == "ReflectionService" or className == "UGCValidationService") then
			report(Shared.CODES.SVC, 100, className)
			return
		end

		if execServiceEnabled and serviceIndexMap[className] then
			if os.clock() - churnWindowStart > 10 then
				churnCount = 0
				churnWindowStart = os.clock()
			end

			churnCount += 1
			if churnCount == 3 then
				report(Shared.CODES.EXEC, 200)
			end
		end
	end

	game.ChildAdded:Connect(onDataModelChildChanged)
	game.ChildRemoved:Connect(onDataModelChildChanged)

	if detections.ConsoleSignature and detections.ConsoleSignature.Enabled then
		watchConsole(report)
	end
end

return table.freeze(EnvMonitor)
