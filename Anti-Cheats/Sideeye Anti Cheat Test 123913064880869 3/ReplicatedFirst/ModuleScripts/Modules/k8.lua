-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.k8
-- Module table freeze and function integrity guard

local Shared = require(script.Parent.Parent.Shared.u5)

local ModuleGuard = {}
local watchedModules = {}
local initialized = false

function ModuleGuard.init(modules: { any })
	if initialized or type(modules) ~= "table" then
		return
	end
	initialized = true

	for idx, modTable in ipairs(modules) do
		if type(modTable) ~= "table" then
			continue
		end

		local capturedFns = {}
		for key, val in pairs(modTable) do
			if type(val) ~= "function" then
				continue
			end

			local ok, source = pcall(debug.info, val, "s")
			capturedFns[key] = {
				fn = val,
				src = (ok and source) or nil,
			}
		end

		table.insert(watchedModules, {
			idx = idx,
			mod = modTable,
			frozen = table.isfrozen(modTable),
			fns = capturedFns,
		})
	end
end

function ModuleGuard.scan(report: (number, number, string?, string?) -> ())
	if not initialized or type(report) ~= "function" then
		return
	end

	for _, entry in ipairs(watchedModules) do
		local modTable = entry.mod
		if entry.frozen and not table.isfrozen(modTable) then
			report(Shared.CODES.GUARD, 850 + entry.idx, nil, "K8:UF:" .. entry.idx)
		end

		for key, expected in pairs(entry.fns) do
			local currentFn = rawget(modTable, key)
			if rawequal(currentFn, expected.fn) and type(currentFn) == "function" then
				if expected.src then
					local ok, source = pcall(debug.info, currentFn, "s")
					if not (ok and source == expected.src and source ~= "[C]") then
						report(
							Shared.CODES.GUARD,
							870 + entry.idx,
							tostring(key),
							"K8:SRC:" .. entry.idx .. ":" .. tostring(key)
						)
					end
				end
			else
				report(
					Shared.CODES.GUARD,
					860 + entry.idx,
					tostring(key),
					"K8:FN:" .. entry.idx .. ":" .. tostring(key)
				)
			end
		end
	end
end

return table.freeze(ModuleGuard)
