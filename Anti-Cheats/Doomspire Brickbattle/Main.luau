-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-13 16:08:34
-- Luau version 6, Types version 3
-- Time taken: 0.155351 seconds

-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
local debug_upvr_2 = debug
local table_upvr_2 = table
local string_upvr = string
local tick_upvr_2 = tick
local tostring_upvr_2 = tostring
local newproxy_upvr = newproxy
local script_upvr = script
local game_upvr_2 = game
local math_upvr_2 = math
local warn_upvr = warn
local Instance_upvr_2 = Instance
local coroutine_upvr = coroutine
local task_upvr_2 = task
local type_upvr_2 = type
local typeof_upvr = typeof
local pcall_upvr_2 = pcall
local getmetatable_upvr_2 = getmetatable
NotAGlobal_1 = "Akinator: You are either using getsenv() or a decompiler you did not make" -- Setting global
NotAGlobal_2 = table_upvr_2.freeze({}) -- Setting global
DefinitelyNOT_AGlobalVariable = {} -- Setting global
local function IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr(arg1) -- Line 55, Named "IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad"
	--[[ Upvalues[1]:
		[1]: table_upvr_2 (readonly)
	]]
	table_upvr_2.insert(DefinitelyNOT_AGlobalVariable, arg1)
end
IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("Hi, we meet again! Remember decompiling scripts doesn't make you special.")
IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("Still looking?")
IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("There's a whole entire world waiting out there for you.")
script_upvr.Name = "LocalScript"
script_upvr:Destroy()
local Players_upvr = game_upvr_2:GetService("Players")
local ReplicatedStorage_upvr_2 = game_upvr_2:GetService("ReplicatedStorage")
local HttpService_upvr_2 = game_upvr_2:GetService("HttpService")
local RunService = game_upvr_2:GetService("RunService")
local ContentProvider_upvr = game_upvr_2:GetService("ContentProvider")
local UserInputService_upvr = game_upvr_2:GetService("UserInputService")
local Chat_upvr = game_upvr_2:GetService("Chat")
local LocalPlayer_upvr = Players_upvr.LocalPlayer
local any_IsStudio_result1_upvr_2 = RunService:IsStudio()
if not any_IsStudio_result1_upvr_2 then
	if game_upvr_2.JobId ~= "00000000-0000-0000-0000-000000000000" then
		any_IsStudio_result1_upvr_2 = false
	else
		any_IsStudio_result1_upvr_2 = true
	end
end
local any_freeze_result1_4_upvr = table_upvr_2.freeze({
	RemoteKey = "Please stop looking...";
	DefaultKickReason = "Exploiting\nIf you believe this is a mistake, please contact a developer.";
	ServiceObfuscation = table_upvr_2.freeze({
		Enabled = false;
		ServicesToIgnore = table_upvr_2.freeze({"Workspace", "Players", "Lighting", "ReplicatedFirst", "ReplicatedStorage", "StarterGui", "StarterPack", "StarterPlayer", "SoundService"});
	});
	MainDetectors = table_upvr_2.freeze({
		AntiRobloxReplicatedStorage = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = true;
				Ban = false;
			});
			HeatLimit = 5;
		});
		AWPExecutorDetection = table_upvr_2.freeze({
			Enabled = false;
			HeatLimit = 11;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = false;
			});
		});
		AntiServerOnlyServiceTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		AntiBTools = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		AntiProximityPromptTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		AntiInfiniteJump = table_upvr_2.freeze({
			Enabled = false;
			HeatLimit = 40;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = false;
			});
		});
		InfiniteYieldDetection = table_upvr_2.freeze({
			Enabled = true;
			MainDetection = false;
			FlyDetection = true;
			AntiVoidDetection = false;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		DexExplorerDetection = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = true;
				Ban = false;
			});
			HeatLimit = 5;
		});
		CMDXDetection = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		PlayerGuiDetections = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		OutputDetection = table_upvr_2.freeze({
			Enabled = true;
			TracelessErrorDetection = table_upvr_2.freeze({
				Enabled = true;
				Punishments = table_upvr_2.freeze({
					DamageDisable = false;
					Kick = false;
					Ban = true;
				});
			});
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			--BlacklistedStrings = table_upvr_2.freeze({"saveinstance", "Save Json Error", "Overwriting Safe File", "getscriptbytecode", "decompile", "vulnerable function", "MessageBusService", "Backdoor", "string.dump", "loadfile", "Script 'load'", "Message: icon is not a valid member of Frame \"1\"", "std::string", "load:0:", "%[exec%]", "Script 'load', Line 0", "Script \"load\", Line 0", "Script \"%[string \"", "Script ''", "Script \"\"", "%[string \"", "Cannot require a non-RobloxScript module from a RobloxScript", "ModuleScript not supported", "Xeno Notification", "ThirdPartyUserService", "Nezur"});
		});
		AssetDetections = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			Detectors = table_upvr_2.freeze({
				DeltaExecutor = table_upvr_2.freeze({
					Disabled = false;
					LogMessage = "Delta detected";
					Assets = table_upvr_2.freeze({"rbxassetid://13365156882", "rbxassetid://13363121645", "rbxassetid://13365407660"});
				});
				OrionLibrary = table_upvr_2.freeze({
					Disabled = false;
					LogMessage = "Orion Library detected";
					Assets = table_upvr_2.freeze({"rbxassetid://8834748103", "rbxassetid://3944703587"});
				});
				DexExplorerModels = table_upvr_2.freeze({
					LogMessage = "Dex Explorer detected";
					Assets = table_upvr_2.freeze({"rbxassetid://492004769", "rbxassetid://418957341", "rbxassetid://3567096419"});
				});
				DexExplorerImages = table_upvr_2.freeze({
					Disabled = false;
					LogMessage = "Dex Explorer detected";
					Assets = table_upvr_2.freeze({"rbxassetid://765660635", "rbxassetid://529659138", "rbxassetid://418957341", "rbxassetid://474172996", "rbxassetid://588745174", "rbxassetid://476354004", "rbxassetid://2764171053", "rbxassetid://5034718180", "rbxassetid://1427967925", "rbxassetid://5642310344", "rbxassetid://5642383285", "rbxassetid://5060023708", "rbxassetid://6511490623", "rbxassetid://6578871732", "rbxassetid://6578933307", "rbxassetid://6579106223"});
				});
				SimpleSpy = table_upvr_2.freeze({
					Disabled = false;
					LogMessage = "SimpleSpy detected";
					Assets = table_upvr_2.freeze({"rbxassetid://6065821980", "rbxassetid://6065821086", "rbxassetid://6065821596", "rbxassetid://6065775281"});
				});
				InfiniteYield = table_upvr_2.freeze({
					Disabled = false;
					LogMessage = "Infinite Yield detected";
					Assets = table_upvr_2.freeze({"rbxassetid://1204397029", "rbxassetid://3523243755", "rbxassetid://4911962991", "rbxassetid://5147488658", "rbxassetid://5147488592"});
				});
				Psyhub = table_upvr_2.freeze({
					LogMessage = "Psyhub detected";
					Assets = table_upvr_2.freeze({"rbxassetid://3042778022"});
				});
				RoXploit = table_upvr_2.freeze({
					LogMessage = "Ro-Xploit detected";
					Assets = table_upvr_2.freeze({"rbxassetid://175137115", "rbxassetid://288643567", "rbxassetid://364364477"});
				});
				RaptorHub = table_upvr_2.freeze({
					LogMessage = "Raptor Hub detected";
					Assets = table_upvr_2.freeze({"rbxassetid://288646117"});
				});
				Hydroxide = table_upvr_2.freeze({
					LogMessage = "Hydroxide detected";
					Assets = table_upvr_2.freeze({"rbxassetid://11389137937"});
				});
			});
		});
	});
	DSBBDetectors = table_upvr_2.freeze({
		AntiGravityTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
		});
		AntiHumanoidTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			CheckInterval = 2;
			RestrictedProperties = table_upvr_2.freeze({
				WalkSpeed = table_upvr_2.freeze({
					AllowedValue = 16;
				});
				JumpPower = table_upvr_2.freeze({
					AllowedValue = 50;
				});
				JumpHeight = table_upvr_2.freeze({
					AllowedValue = 7.199999809265137;
				});
				UseJumpPower = table_upvr_2.freeze({
					AllowedValue = true;
				});
				MaxHealth = table_upvr_2.freeze({
					AllowedValue = 100;
				});
			});
		});
		AntiFallenPartsDestroyHeightTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			NormalHeight = -500;
		});
		AntiBodyMover = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			CheckInterval = 0.25;
		});
		HBEDetection = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = true;
				Ban = false;
			});
		});
		AntiCrucialPartsTamper = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = false;
				Kick = false;
				Ban = true;
			});
			CrucialInstanceInfo = table_upvr_2.freeze({
				Baseplates = #workspace:WaitForChild("Baseplates", 120):GetChildren();
				KillParts = #workspace:WaitForChild("KillParts", 120):GetChildren();
			});
		});
		MismatchMovementDetector = table_upvr_2.freeze({
			Enabled = true;
			Punishments = table_upvr_2.freeze({
				DamageDisable = true;
				Kick = false;
				Ban = false;
			});
			MaxFlags = 6;
			MaxCount = 20;
			FlagResetInterval = 240;
			HookAttemptInterval = 0.2;
			SurveyInterval = 0.5;
			PhysicsStep = (1/60);
			AccuracyTable = table_upvr_2.freeze({table_upvr_2.freeze({
				Accuracy = 1.5;
				Minimum = -11;
				Maximum = 14.7;
				Flaggable = true;
			}), table_upvr_2.freeze({
				Accuracy = 0.9;
				Minimum = -16;
				Maximum = 15.3;
				Flaggable = true;
			}), table_upvr_2.freeze({
				Accuracy = 0.6;
				Minimum = -25;
				Maximum = 15.6;
				Flaggable = true;
			}), table_upvr_2.freeze({
				Accuracy = 0.25;
				Minimum = -37;
				Maximum = 13.8;
				Flaggable = false;
			}), table_upvr_2.freeze({
				Accuracy = 0.12;
				Minimum = -46;
				Maximum = 11.9;
				Flaggable = false;
			}), table_upvr_2.freeze({
				Accuracy = 0;
				Minimum = -68;
				Maximum = 8;
				Flaggable = false;
			})});
		});
	});
})
local tbl_122_upvr = {}
if #string_upvr.sub(tostring_upvr_2(newproxy_upvr(false)), 13, 28) ~= 16 then
else
end
local random_state_upvr_2 = Random.new()
local function RandomString_upvr() -- Line 597, Named "RandomString"
	--[[ Upvalues[2]:
		[1]: random_state_upvr_2 (readonly)
		[2]: string_upvr (readonly)
	]]
	local var615 = ""
	for _ = 1, random_state_upvr_2:NextInteger(15, 36) do
		var615 = var615..string_upvr.format("%x", random_state_upvr_2:NextInteger(0, 15))
	end
	return var615
end
local select_upvr_2 = select
local xpcall_upvr = xpcall
local function GetCallerFromXpcall_upvr(arg1) -- Line 607, Named "GetCallerFromXpcall"
	--[[ Upvalues[3]:
		[1]: select_upvr_2 (readonly)
		[2]: xpcall_upvr (readonly)
		[3]: debug_upvr_2 (readonly)
	]]
	return select_upvr_2(2, xpcall_upvr(arg1, function() -- Line 608
		--[[ Upvalues[1]:
			[1]: debug_upvr_2 (copied, readonly)
		]]
		return debug_upvr_2.info(2, 'f')
	end))
end
local function _(arg1) -- Line 613, Named "IsHooked"
	--[[ Upvalues[3]:
		[1]: coroutine_upvr (readonly)
		[2]: pcall_upvr_2 (readonly)
		[3]: string_upvr (readonly)
	]]
	local var621
	for i_2 = 1, 198 do
		var621 = coroutine_upvr.wrap(var621)
	end
	local var518_result1_6, var518_result2_6 = pcall_upvr_2(var621)
	if not var518_result1_6 then
		i_2 = string_upvr.find(var518_result2_6, "C stack overflow")
		if i_2 then
			i_2 = true
			return i_2
		end
	end
	return false
end
local function _(arg1) -- Line 627, Named "IsReferenced"
	--[[ Upvalues[1]:
		[1]: task_upvr_2 (readonly)
	]]
	local tbl_43 = {{}, 1, "String"}
	tbl_43[4] = arg1
	local setmetatable_result1_3 = setmetatable(tbl_43, {
		__mode = "kv";
	})
	repeat
		task_upvr_2.wait()
	until not setmetatable_result1_3[1]
	task_upvr_2.wait(0.2)
	if #setmetatable_result1_3 ~= 3 or rawlen(setmetatable_result1_3) ~= 3 then
		return true
	end
	return false
end
local GetCallerFromXpcall_upvr_result1_upvr = GetCallerFromXpcall_upvr(function() -- Line 648
	--[[ Upvalues[1]:
		[1]: game_upvr_2 (readonly)
	]]
	return game_upvr_2:____()
end)
local function IsTostringDetected_upvr(arg1) -- Line 652, Named "IsTostringDetected"
	--[[ Upvalues[6]:
		[1]: newproxy_upvr (readonly)
		[2]: getmetatable_upvr_2 (readonly)
		[3]: RandomString_upvr (readonly)
		[4]: GetCallerFromXpcall_upvr_result1_upvr (readonly)
		[5]: game_upvr_2 (readonly)
		[6]: pcall_upvr_2 (readonly)
	]]
	local newproxy_upvr_result1_2 = newproxy_upvr(true)
	local var632_upvw = false
	getmetatable_upvr_2(newproxy_upvr_result1_2).__tostring = function() -- Line 656
		--[[ Upvalues[2]:
			[1]: var632_upvw (read and write)
			[2]: RandomString_upvr (copied, readonly)
		]]
		var632_upvw = true
		return RandomString_upvr()
	end
	getmetatable_upvr_2(newproxy_upvr_result1_2).__metatable = RandomString_upvr()
	if arg1 == GetCallerFromXpcall_upvr_result1_upvr then
		game_upvr_2:GetFullName()
	end
	pcall_upvr_2(arg1, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2, newproxy_upvr_result1_2)
	return var632_upvw
end
local function IsRobloxLocked_upvr(arg1) -- Line 672, Named "IsRobloxLocked"
	--[[ Upvalues[1]:
		[1]: pcall_upvr_2 (readonly)
	]]
	return not pcall_upvr_2(function() -- Line 673
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		return arg1.GetFullName(arg1)
	end)
end
local function Encrypt_upvr(arg1, arg2) -- Line 682, Named "Encrypt"
	--[[ Upvalues[1]:
		[1]: string_upvr (readonly)
	]]
	local var637 = ""
	local len_4 = #arg2
	for i_3 = 1, #arg1 do
		local var639 = i_3 % len_4 + 1
		var637 = var637..string_upvr.char((string_upvr.byte(arg1, i_3, i_3) + string_upvr.byte(arg2, var639, var639)) % 126 + 1)
	end
	return var637
end
local function _(arg1, arg2) -- Line 694, Named "Decrypt"
	--[[ Upvalues[1]:
		[1]: string_upvr (readonly)
	]]
	local var642 = ""
	local len_2 = #arg2
	for i_4 = 1, #arg1 do
		local var644 = i_4 % len_2 + 1
		var642 = var642..string_upvr.char((string_upvr.byte(arg1, i_4, i_4) - string_upvr.byte(arg2, var644, var644)) % 126 - 1)
	end
	return var642
end
local function Round_upvr(arg1) -- Line 706, Named "Round"
	--[[ Upvalues[1]:
		[1]: math_upvr_2 (readonly)
	]]
	return math_upvr_2.floor(arg1 * 100) / 100
end
local function IsBGSuspicious_upvr(arg1) -- Line 710, Named "IsBGSuspicious"
	local var645 = false
	if arg1.P == 90000 then
		if arg1.MaxTorque ~= vector.one * 9000000000 then
			var645 = false
		else
			var645 = true
		end
	end
	return var645
end
local function Crash_upvr() -- Line 714, Named "Crash"
	--[[ Upvalues[5]:
		[1]: any_IsStudio_result1_upvr_2 (readonly)
		[2]: warn_upvr (readonly)
		[3]: debug_upvr_2 (readonly)
		[4]: IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr (readonly)
		[5]: string_upvr (readonly)
	]]
	if any_IsStudio_result1_upvr_2 then
		warn_upvr("Client Crash attempted in Roblox Studio", debug_upvr_2.traceback())
	else
		IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("Noooooo")
		while true do
			debug_upvr_2.setmemorycategory(string_upvr.rep('\n', 1073741824))
		end
	end
end
local function _() -- Line 727, Named "Close"
	--[[ Upvalues[4]:
		[1]: any_IsStudio_result1_upvr_2 (readonly)
		[2]: warn_upvr (readonly)
		[3]: debug_upvr_2 (readonly)
		[4]: Instance_upvr_2 (readonly)
	]]
	if any_IsStudio_result1_upvr_2 then
		warn_upvr("Client Close attempted in Roblox Studio", debug_upvr_2.traceback())
	else
		local any_new_result1 = Instance_upvr_2.new("Explosion")
		any_new_result1.Parent = workspace
		any_new_result1.Position = workspace.CurrentCamera.CFrame.Position
		any_new_result1.TimeScale = tonumber("nan")
	end
end
local function Kick_upvr(arg1, arg2) -- Line 741, Named "Kick"
	--[[ Upvalues[4]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: any_freeze_result1_4_upvr (readonly)
		[3]: task_upvr_2 (readonly)
		[4]: Crash_upvr (readonly)
	]]
	local var647
	local function INLINED_8() -- Internal function, doesn't exist in bytecode
		var647 = arg1
		return var647
	end
	if arg2 ~= true or not INLINED_8() then
		var647 = any_freeze_result1_4_upvr.DefaultKickReason
	end
	LocalPlayer_upvr:Kick(var647)
	var647 = Crash_upvr
	task_upvr_2.delay(10, var647)
end
local SoundService_upvr = game_upvr_2:GetService("SoundService")
local function _() -- Line 747, Named "Troll"
	--[[ Upvalues[3]:
		[1]: Instance_upvr_2 (readonly)
		[2]: SoundService_upvr (readonly)
		[3]: IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr (readonly)
	]]
	local any_new_result1_4 = Instance_upvr_2.new("Sound")
	any_new_result1_4.Parent = SoundService_upvr
	any_new_result1_4.SoundId = "rbxassetid://7266001792"
	any_new_result1_4:GetPropertyChangedSignal("IsLoaded"):Wait()
	any_new_result1_4:Play()
	IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("Ha!!")
end
local function GetBackpack_upvr() -- Line 757, Named "GetBackpack"
	--[[ Upvalues[2]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: Kick_upvr (readonly)
	]]
	local Backpack = LocalPlayer_upvr:WaitForChild("Backpack", 60)
	if not Backpack then
		Kick_upvr("BP (0x1)")
		return
	end
	if Backpack.ClassName ~= "Backpack" then
		Kick_upvr("BP (0x2)")
		return
	end
	return Backpack
end
local function GetPlayerGui_upvr() -- Line 773, Named "GetPlayerGui"
	--[[ Upvalues[2]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: Kick_upvr (readonly)
	]]
	local PlayerGui_2 = LocalPlayer_upvr:WaitForChild("PlayerGui", 60)
	if not PlayerGui_2 then
		Kick_upvr("PGUI (0x1)")
		return
	end
	if PlayerGui_2.ClassName ~= "PlayerGui" then
		Kick_upvr("PGUI (0x2)")
		return
	end
	return PlayerGui_2
end
local var652_upvw
local var653_upvw
local function GetRemote_upvr() -- Line 792, Named "GetRemote"
	--[[ Upvalues[6]:
		[1]: var653_upvw (read and write)
		[2]: ReplicatedStorage_upvr_2 (readonly)
		[3]: string_upvr (readonly)
		[4]: Kick_upvr (readonly)
		[5]: coroutine_upvr (readonly)
		[6]: task_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [2] 3. Error Block 2 start (CF ANALYSIS FAILED)
	do
		return var653_upvw
	end
	-- KONSTANTERROR: [2] 3. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 5. Error Block 3 start (CF ANALYSIS FAILED)
	var653_upvw = ReplicatedStorage_upvr_2:WaitForChild("Bastion"..string_upvr.rep('\t', 20).."Still here?", 120)
	-- KONSTANTERROR: [4] 5. Error Block 3 end (CF ANALYSIS FAILED)
end
local function FireServer_upvr(...) -- Line 832, Named "FireServer"
	--[[ Upvalues[1]:
		[1]: GetRemote_upvr (readonly)
	]]
	return GetRemote_upvr():FireServer(...)
end
local function FireAction_upvr(arg1, ...) -- Line 836, Named "FireAction"
	--[[ Upvalues[3]:
		[1]: var652_upvw (read and write)
		[2]: FireServer_upvr (readonly)
		[3]: Encrypt_upvr (readonly)
	]]
	if var652_upvw then
		return FireServer_upvr(Encrypt_upvr(arg1, var652_upvw), ...)
	end
end
local function GetPunishmentFromConfig_upvr(arg1) -- Line 842, Named "GetPunishmentFromConfig"
	--[[ Upvalues[2]:
		[1]: typeof_upvr (readonly)
		[2]: string_upvr (readonly)
	]]
	if typeof_upvr(arg1) ~= "table" then
		return ""
	end
	local var658
	if var658 then
		var658 = "log"
		local var662
		for i_5, v in pairs(arg1.Punishments) do
			if v == true then
				if string_upvr.lower(i_5) == "damagedisable" then
					var662 = "disable-damage"
				else
					var662 = string_upvr.lower(i_5)
				end
				var658 = var662
				return var658
			end
		end
		return var658
	end
	return ""
end
local function Log_upvr(arg1, arg2) -- Line 865, Named "Log"
	--[[ Upvalues[8]:
		[1]: typeof_upvr (readonly)
		[2]: var652_upvw (read and write)
		[3]: type_upvr_2 (readonly)
		[4]: task_upvr_2 (readonly)
		[5]: Crash_upvr (readonly)
		[6]: FireAction_upvr (readonly)
		[7]: Encrypt_upvr (readonly)
		[8]: string_upvr (readonly)
	]]
	if typeof_upvr(arg1) ~= "string" or typeof_upvr(arg2) ~= "string" then
	else
		if arg1 == "" then return end
		if var652_upvw and type_upvr_2(var652_upvw) == "string" then
			if arg1 ~= "disable-damage" and arg1 ~= "log" then
				task_upvr_2.delay(10, Crash_upvr)
			end
			return FireAction_upvr("Log", arg1, Encrypt_upvr(string_upvr.sub(arg2, 1, 1000), var652_upvw))
		end
	end
end
local function LogTamperProtection_upvr(arg1, arg2) -- Line 885, Named "LogTamperProtection"
	--[[ Upvalues[2]:
		[1]: Log_upvr (readonly)
		[2]: Crash_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 5. Error Block 7 start (CF ANALYSIS FAILED)
	local var663 = '('..arg1..')'
	if not var663 then
		-- KONSTANTERROR: [9] 10. Error Block 3 start (CF ANALYSIS FAILED)
		var663 = ""
		-- KONSTANTERROR: [9] 10. Error Block 3 end (CF ANALYSIS FAILED)
	end
	Log_upvr("ban", `BASTION TAMPER PROTECTION {var663}\n{arg2 or "No additional information provided"}`)
	Crash_upvr()
	-- KONSTANTERROR: [4] 5. Error Block 7 end (CF ANALYSIS FAILED)
end
local function LogBypassClientAttempt_upvr(arg1, arg2) -- Line 890, Named "LogBypassClientAttempt"
	--[[ Upvalues[2]:
		[1]: Log_upvr (readonly)
		[2]: Crash_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 5. Error Block 7 start (CF ANALYSIS FAILED)
	local var664 = '('..arg1..')'
	if not var664 then
		-- KONSTANTERROR: [9] 10. Error Block 3 start (CF ANALYSIS FAILED)
		var664 = ""
		-- KONSTANTERROR: [9] 10. Error Block 3 end (CF ANALYSIS FAILED)
	end
	Log_upvr("ban", `BASTION TAMPER PROTECTION: CLIENT BYPASS ATTEMPTED BY PLAYER {var664}\n{arg2 or "No additional information provided"}`)
	Crash_upvr()
	-- KONSTANTERROR: [4] 5. Error Block 7 end (CF ANALYSIS FAILED)
end
local function AddDetector(arg1, arg2, arg3) -- Line 895
	--[[ Upvalues[3]:
		[1]: type_upvr_2 (readonly)
		[2]: table_upvr_2 (readonly)
		[3]: tbl_122_upvr (readonly)
	]]
	if arg3 and type_upvr_2(arg3) == "function" then
		if not arg3() then return end
	end
	local tbl_86 = {
		Settings = table_upvr_2.freeze(table_upvr_2.clone(arg1));
	}
	tbl_86.Function = arg2
	table_upvr_2.insert(tbl_122_upvr, table_upvr_2.freeze(tbl_86))
end
IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr("It's time to lock in my friend.")
local gcinfo_upvr = gcinfo
local collectgarbage_upvr = collectgarbage
AddDetector({
	Interval = 5;
}, function() -- Line 911
	--[[ Upvalues[4]:
		[1]: gcinfo_upvr (readonly)
		[2]: collectgarbage_upvr (readonly)
		[3]: Log_upvr (readonly)
		[4]: task_upvr_2 (readonly)
	]]
	if gcinfo_upvr() ~= collectgarbage_upvr("count") then
		Log_upvr("ban", "GC Spoofing detected")
		task_upvr_2.wait(9000000000)
	end
end)
AddDetector({
	Interval = 5;
}, function() -- Line 928
	--[[ Upvalues[5]:
		[1]: pcall_upvr_2 (readonly)
		[2]: HttpService_upvr_2 (readonly)
		[3]: string_upvr (readonly)
		[4]: Log_upvr (readonly)
		[5]: task_upvr_2 (readonly)
	]]
	local var518_result1_3, var518_result2 = pcall_upvr_2(HttpService_upvr_2.RequestInternal, HttpService_upvr_2)
	if not var518_result1_3 then
		if string_upvr.match(var518_result2, "blocked") then
			Log_upvr("ban", "Wave Executor detected")
			task_upvr_2.wait(9000000000)
		end
	end
end)
local CoreGui_upvr = game_upvr_2:GetService("CoreGui")
AddDetector({
	RunOn = game_upvr_2.DescendantAdded;
}, function(arg1) -- Line 938
	--[[ Upvalues[5]:
		[1]: pcall_upvr_2 (readonly)
		[2]: string_upvr (readonly)
		[3]: CoreGui_upvr (readonly)
		[4]: Log_upvr (readonly)
		[5]: task_upvr_2 (readonly)
	]]
	local var518_result1_5, var518_result2_3 = pcall_upvr_2(function() -- Line 939
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		return arg1:GetFullName()
	end)
	local function INLINED_9() -- Internal function, doesn't exist in bytecode
		local var518_result1, var518_result2_2 = pcall_upvr_2(function() -- Line 944
			--[[ Upvalues[2]:
				[1]: arg1 (readonly)
				[2]: CoreGui_upvr (copied, readonly)
			]]
			return arg1:IsDescendantOf(CoreGui_upvr)
		end)
		return var518_result1
	end
	if var518_result1_5 and string_upvr.find(var518_result2_3, "^CoreGui") and (not INLINED_9() or var518_result2_2) then
		Log_upvr("ban", "KRNL Executor detected")
		task_upvr_2.wait(9000000000)
	end
end)
local StarterGui_upvr = game_upvr_2:GetService("StarterGui")
local TextChatService_upvr = game_upvr_2:GetService("TextChatService")
local GuiService_upvr_2 = game_upvr_2:GetService("GuiService")
AddDetector({
	Interval = 0.5;
}, function() -- Line 956
	--[[ Upvalues[9]:
		[1]: UserInputService_upvr (readonly)
		[2]: pcall_upvr_2 (readonly)
		[3]: StarterGui_upvr (readonly)
		[4]: TextChatService_upvr (readonly)
		[5]: Chat_upvr (readonly)
		[6]: IsRobloxLocked_upvr (readonly)
		[7]: GuiService_upvr_2 (readonly)
		[8]: Log_upvr (readonly)
		[9]: task_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local any_GetFocusedTextBox_result1_2 = UserInputService_upvr:GetFocusedTextBox()
	local var689
	if any_GetFocusedTextBox_result1_2 then
		var689 = "DeveloperConsoleVisible"
		local var518_result1_4, var518_result2_5 = pcall_upvr_2(StarterGui_upvr.GetCore, StarterGui_upvr, var689)
		local class_ChatInputBarConfiguration = TextChatService_upvr:FindFirstChildOfClass("ChatInputBarConfiguration")
		var689 = Chat_upvr.LoadDefaultChat
		if var689 then
			if TextChatService_upvr.ChatVersion ~= Enum.ChatVersion.TextChatService then
				var689 = false
			else
				var689 = true
			end
		end
		if class_ChatInputBarConfiguration then
		end
		if IsRobloxLocked_upvr(any_GetFocusedTextBox_result1_2) and (not var518_result1_4 or not var518_result2_5) or not GuiService_upvr_2.MenuIsOpen and (not var689 or not class_ChatInputBarConfiguration.Enabled) then
			Log_upvr("ban", "Exploit GUI Presence detected")
			task_upvr_2.wait(9000000000)
		end
	end
end)
local GetCallerFromXpcall_result1_upvr = GetCallerFromXpcall_upvr(function() -- Line 649
	--[[ Upvalues[1]:
		[1]: game_upvr_2 (readonly)
	]]
	game_upvr_2.____ = nil
end)
local GetCallerFromXpcall_result1_upvr_3 = GetCallerFromXpcall_upvr(function() -- Line 650
	--[[ Upvalues[1]:
		[1]: game_upvr_2 (readonly)
	]]
	return game_upvr_2.____
end)
AddDetector({
	Interval = 1;
}, function() -- Line 1013
	--[[ Upvalues[7]:
		[1]: GetCallerFromXpcall_upvr_result1_upvr (readonly)
		[2]: GetCallerFromXpcall_upvr (readonly)
		[3]: game_upvr_2 (readonly)
		[4]: GetCallerFromXpcall_result1_upvr (readonly)
		[5]: GetCallerFromXpcall_result1_upvr_3 (readonly)
		[6]: Log_upvr (readonly)
		[7]: task_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [7] 7. Error Block 2 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [7] 7. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [21] 19. Error Block 7 start (CF ANALYSIS FAILED)
	Log_upvr("ban", "Executor Presence detected: getrawmetatable hook detected")
	task_upvr_2.wait(9000000000)
	-- KONSTANTERROR: [21] 19. Error Block 7 end (CF ANALYSIS FAILED)
end)
AddDetector({
	Interval = 5;
}, function() -- Line 1025
	--[[ Upvalues[3]:
		[1]: table_upvr_2 (readonly)
		[2]: Log_upvr (readonly)
		[3]: task_upvr_2 (readonly)
	]]
	local function INLINED_10() -- Internal function, doesn't exist in bytecode
		tbl_106[1] = buffer.create(0)
		local tbl_106 = {}
		return table_upvr_2.isfrozen(table_upvr_2.freeze(tbl_106))
	end
	if table_upvr_2.isfrozen({}) or not INLINED_10() then
		Log_upvr("ban", "Executor Presence detected: table.isfrozen hook detected (0x1)")
		task_upvr_2.wait(9000000000)
	end
end)
AddDetector({
	Interval = 5;
}, function() -- Line 1033
	--[[ Upvalues[6]:
		[1]: ContentProvider_upvr (readonly)
		[2]: var653_upvw (read and write)
		[3]: IsTostringDetected_upvr (readonly)
		[4]: Log_upvr (readonly)
		[5]: task_upvr_2 (readonly)
		[6]: pcall_upvr_2 (readonly)
	]]
	if IsTostringDetected_upvr(ContentProvider_upvr.GetAssetFetchStatus) then
		Log_upvr("ban", "GetAssetFetchStatus hook detected (0x1)")
		task_upvr_2.wait(9000000000)
	end
	if IsTostringDetected_upvr(var653_upvw.FireServer) then
		pcall_upvr_2(Log_upvr, "ban", "FireServer hook detected (0x1)")
		task_upvr_2.wait(9000000000)
	end
end)
AddDetector({
	Interval = 5;
}, function() -- Line 1071
	--[[ Upvalues[9]:
		[1]: ContentProvider_upvr (readonly)
		[2]: newproxy_upvr (readonly)
		[3]: pcall_upvr_2 (readonly)
		[4]: Log_upvr (readonly)
		[5]: task_upvr_2 (readonly)
		[6]: RandomString_upvr (readonly)
		[7]: type_upvr_2 (readonly)
		[8]: typeof_upvr (readonly)
		[9]: tostring_upvr_2 (readonly)
	]]
	local GetAssetFetchStatus_2 = ContentProvider_upvr.GetAssetFetchStatus
	local newproxy_upvr_result1 = newproxy_upvr(false)
	if pcall_upvr_2(GetAssetFetchStatus_2, ContentProvider_upvr, newproxy_upvr_result1) or pcall_upvr_2(GetAssetFetchStatus_2, newproxy_upvr_result1) then
		Log_upvr("ban", "GetAssetFetchStatus hook detected (0x2)")
		task_upvr_2.wait(9000000000)
	end
	local GetAssetFetchStatus_2_result1 = GetAssetFetchStatus_2(ContentProvider_upvr, RandomString_upvr())
	if type_upvr_2(GetAssetFetchStatus_2_result1) ~= "userdata" or typeof_upvr(GetAssetFetchStatus_2_result1) ~= "EnumItem" or tostring_upvr_2(GetAssetFetchStatus_2_result1.EnumType) ~= "AssetFetchStatus" then
		Log_upvr("ban", "GetAssetFetchStatus hook detected (0x3)")
		task_upvr_2.wait(9000000000)
	end
	if 4 < GetAssetFetchStatus_2_result1.Value then
		Log_upvr("ban", "GetAssetFetchStatus hook detected (0x4)")
		task_upvr_2.wait(9000000000)
	end
end)
local MainDetectors_2 = any_freeze_result1_4_upvr.MainDetectors
if MainDetectors_2.AntiRobloxReplicatedStorage.Enabled then
	local const_number_upvw_3 = 0
	local AntiRobloxReplicatedStorage_upvr_2 = any_freeze_result1_4_upvr.MainDetectors.AntiRobloxReplicatedStorage
	AddDetector({
		Interval = 1;
	}, function() -- Line 1108
		--[[ Upvalues[7]:
			[1]: game_upvr_2 (readonly)
			[2]: newproxy_upvr (readonly)
			[3]: task_upvr_2 (readonly)
			[4]: const_number_upvw_3 (read and write)
			[5]: AntiRobloxReplicatedStorage_upvr_2 (readonly)
			[6]: Log_upvr (readonly)
			[7]: GetPunishmentFromConfig_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		local _ = {game_upvr_2.RobloxReplicatedStorage, newproxy_upvr(true), {}, newproxy_upvr()}
		local _ = {
			__mode = 'v';
		}
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [29] 23. Error Block 5 start (CF ANALYSIS FAILED)
		task_upvr_2.wait()
		-- KONSTANTERROR: [29] 23. Error Block 5 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [23] 17. Error Block 2 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [23] 17. Error Block 2 end (CF ANALYSIS FAILED)
	end)
end
AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AWPExecutorDetection.Enabled
if AntiRobloxReplicatedStorage_upvr_2 then
	AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AWPExecutorDetection
	local getfenv_upvr_2 = getfenv
	local var719_upvw = 0
	AddDetector({
		Interval = 0;
	}, function() -- Line 1161
		--[[ Upvalues[8]:
			[1]: tick_upvr_2 (readonly)
			[2]: getfenv_upvr_2 (readonly)
			[3]: var719_upvw (read and write)
			[4]: AntiRobloxReplicatedStorage_upvr_2 (readonly)
			[5]: Log_upvr (readonly)
			[6]: GetPunishmentFromConfig_upvr (readonly)
			[7]: Round_upvr (readonly)
			[8]: task_upvr_2 (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 14 start (CF ANALYSIS FAILED)
		for _ = 1, 10000 do
			getfenv_upvr_2()
		end
		local var506_result1 = tick_upvr_2()
		for _ = 1, 10000 do
		end
		local var723 = (var506_result1 - tick_upvr_2()) / (tick_upvr_2() - var506_result1)
		-- KONSTANTERROR: [0] 1. Error Block 14 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [33] 31. Error Block 7 start (CF ANALYSIS FAILED)
		Log_upvr(GetPunishmentFromConfig_upvr(AntiRobloxReplicatedStorage_upvr_2), `AWP executor detected (Lag ratio: {Round_upvr(var723)})`)
		task_upvr_2.wait(9000000000)
		do
			return
		end
		-- KONSTANTERROR: [33] 31. Error Block 7 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [52] 48. Error Block 8 start (CF ANALYSIS FAILED)
		var719_upvw = 0
		-- KONSTANTERROR: [52] 48. Error Block 8 end (CF ANALYSIS FAILED)
	end)
end
AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AntiServerOnlyServiceTamper.Enabled
if AntiRobloxReplicatedStorage_upvr_2 then
	AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AntiServerOnlyServiceTamper
	local ServerStorage_upvr_2 = game_upvr_2:GetService("ServerStorage")
	local ServerScriptService_upvr = game_upvr_2:GetService("ServerScriptService")
	AddDetector({
		Interval = 5;
	}, function() -- Line 1197
		--[[ Upvalues[6]:
			[1]: ServerStorage_upvr_2 (readonly)
			[2]: Log_upvr (readonly)
			[3]: GetPunishmentFromConfig_upvr (readonly)
			[4]: AntiRobloxReplicatedStorage_upvr_2 (readonly)
			[5]: task_upvr_2 (readonly)
			[6]: ServerScriptService_upvr (readonly)
		]]
		if 0 < #ServerStorage_upvr_2:GetChildren() then
			ServerStorage_upvr_2:ClearAllChildren()
			Log_upvr(GetPunishmentFromConfig_upvr(AntiRobloxReplicatedStorage_upvr_2), "Detected tampering of ServerStorage")
			task_upvr_2.wait(9000000000)
		end
		if 0 < #ServerScriptService_upvr:GetChildren() then
			ServerScriptService_upvr:ClearAllChildren()
			Log_upvr(GetPunishmentFromConfig_upvr(AntiRobloxReplicatedStorage_upvr_2), "Detected tampering of ServerScriptService")
			task_upvr_2.wait(9000000000)
		end
	end)
end
AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AntiBTools.Enabled
if AntiRobloxReplicatedStorage_upvr_2 then
	AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.AntiBTools
	AddDetector({
		RunOn = LocalPlayer_upvr.CharacterAdded;
	}, function() -- Line 1216
		--[[ Upvalues[4]:
			[1]: Log_upvr (readonly)
			[2]: GetPunishmentFromConfig_upvr (readonly)
			[3]: AntiRobloxReplicatedStorage_upvr_2 (readonly)
			[4]: GetBackpack_upvr (readonly)
		]]
		local function Check(arg1) -- Line 1217
			--[[ Upvalues[3]:
				[1]: Log_upvr (copied, readonly)
				[2]: GetPunishmentFromConfig_upvr (copied, readonly)
				[3]: AntiRobloxReplicatedStorage_upvr_2 (copied, readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [17] 11. Error Block 10 start (CF ANALYSIS FAILED)
			if arg1.BinType == Enum.BinType.Hammer or arg1.BinType == Enum.BinType.GameTool then
				-- KONSTANTERROR: [29] 17. Error Block 9 start (CF ANALYSIS FAILED)
				arg1:Destroy()
				Log_upvr(GetPunishmentFromConfig_upvr(AntiRobloxReplicatedStorage_upvr_2), "BTools Detected")
				-- KONSTANTERROR: [29] 17. Error Block 9 end (CF ANALYSIS FAILED)
			end
			-- KONSTANTERROR: [17] 11. Error Block 10 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [38] 25. Error Block 8 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [38] 25. Error Block 8 end (CF ANALYSIS FAILED)
		end
		local GetBackpack_result1 = GetBackpack_upvr()
		GetBackpack_result1.ChildAdded:Connect(Check)
		for _, v_2 in GetBackpack_result1:GetChildren() do
			Check(v_2)
		end
	end)
end
AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.DexExplorerDetection.Enabled
if AntiRobloxReplicatedStorage_upvr_2 then
	AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.DexExplorerDetection
	local var507_result1_upvr = tostring_upvr_2(math_upvr_2.random())
	Instance_upvr_2.new("BoolValue", Chat_upvr).Name = var507_result1_upvr
	local setmetatable_result1_6_upvr = setmetatable({}, {
		__mode = 'v';
	})
	local const_number_upvw_2 = 0
	AddDetector({
		Interval = 0;
	}, function() -- Line 1253
		--[[ Upvalues[10]:
			[1]: game_upvr_2 (readonly)
			[2]: task_upvr_2 (readonly)
			[3]: setmetatable_result1_6_upvr (readonly)
			[4]: Chat_upvr (readonly)
			[5]: var507_result1_upvr (readonly)
			[6]: string_upvr (readonly)
			[7]: const_number_upvw_2 (read and write)
			[8]: AntiRobloxReplicatedStorage_upvr_2 (readonly)
			[9]: Log_upvr (readonly)
			[10]: GetPunishmentFromConfig_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 13 start (CF ANALYSIS FAILED)
		if not game_upvr_2:IsLoaded() then
			game_upvr_2.Loaded:Wait()
		end
		task_upvr_2.wait(3)
		setmetatable_result1_6_upvr[1] = {}
		setmetatable_result1_6_upvr[2] = Chat_upvr:FindFirstChild(var507_result1_upvr)
		-- KONSTANTERROR: [0] 1. Error Block 13 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [31] 25. Error Block 5 start (CF ANALYSIS FAILED)
		setmetatable_result1_6_upvr[3] = string_upvr.rep("ab", 2048)
		setmetatable_result1_6_upvr[3] = nil
		task_upvr_2.wait()
		-- KONSTANTERROR: [31] 25. Error Block 5 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [27] 22. Error Block 4 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [27] 22. Error Block 4 end (CF ANALYSIS FAILED)
	end)
end
AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.InfiniteYieldDetection.Enabled
if AntiRobloxReplicatedStorage_upvr_2 then
	AntiRobloxReplicatedStorage_upvr_2 = MainDetectors_2.InfiniteYieldDetection
	local var744_upvr = AntiRobloxReplicatedStorage_upvr_2
	if var744_upvr.MainDetection then
		local setmetatable_result1_4_upvw = setmetatable({}, {
			__mode = 'v';
		})
		AddDetector({
			Interval = 0;
		}, function() -- Line 1307
			--[[ Upvalues[7]:
				[1]: game_upvr_2 (readonly)
				[2]: task_upvr_2 (readonly)
				[3]: setmetatable_result1_4_upvw (readonly)
				[4]: string_upvr (readonly)
				[5]: Log_upvr (readonly)
				[6]: GetPunishmentFromConfig_upvr (readonly)
				[7]: var744_upvr (readonly)
			]]
			if not game_upvr_2:IsLoaded() then
				game_upvr_2.Loaded:Wait()
			end
			task_upvr_2.wait(3)
			setmetatable_result1_4_upvw[1] = {}
			setmetatable_result1_4_upvw[2] = game_upvr_2:GetService("NetworkClient")
			while setmetatable_result1_4_upvw[1] ~= nil do
				setmetatable_result1_4_upvw[3] = string_upvr.rep("ab", 2048)
				setmetatable_result1_4_upvw[3] = nil
				task_upvr_2.wait()
			end
			print(setmetatable_result1_4_upvw[2])
			if setmetatable_result1_4_upvw[2] ~= nil then
				Log_upvr(GetPunishmentFromConfig_upvr(var744_upvr), "Infinite Yield detected")
				task_upvr_2.wait(9000000000)
			end
		end)
	end
	setmetatable_result1_4_upvw = var744_upvr.FlyDetection
	if setmetatable_result1_4_upvw then
		setmetatable_result1_4_upvw = AddDetector
		setmetatable_result1_4_upvw({
			Interval = 1;
		}, function() -- Line 1340
			--[[ Upvalues[6]:
				[1]: LocalPlayer_upvr (readonly)
				[2]: IsBGSuspicious_upvr (readonly)
				[3]: Log_upvr (readonly)
				[4]: GetPunishmentFromConfig_upvr (readonly)
				[5]: var744_upvr (readonly)
				[6]: task_upvr_2 (readonly)
			]]
			local Character_6 = LocalPlayer_upvr.Character
			if not Character_6 then
				Character_6 = LocalPlayer_upvr.CharacterAdded:Wait()
			end
			local var756 = Character_6
			if var756 then
				var756 = Character_6:FindFirstChild("HumanoidRootPart")
			end
			if var756 then
				for _, v_3 in var756:GetChildren() do
					if v_3:IsA("BodyGyro") then
						if IsBGSuspicious_upvr(v_3) then
							Log_upvr(GetPunishmentFromConfig_upvr(var744_upvr), "Infinite Yield detected: Fly/VehicleFly detected")
							task_upvr_2.wait(9000000000)
						end
					end
				end
			end
		end)
	end
	setmetatable_result1_4_upvw = var744_upvr.AntiVoidDetection
	if setmetatable_result1_4_upvw then
		setmetatable_result1_4_upvw = AddDetector
		setmetatable_result1_4_upvw({
			RunOn = LocalPlayer_upvr.CharacterAdded;
		}, function(arg1) -- Line 1358
			--[[ Upvalues[5]:
				[1]: pcall_upvr_2 (readonly)
				[2]: task_upvr_2 (readonly)
				[3]: Log_upvr (readonly)
				[4]: GetPunishmentFromConfig_upvr (readonly)
				[5]: var744_upvr (readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 31 start (CF ANALYSIS FAILED)
			local var762_upvw
			local var763_upvw
			while not (not var762_upvw or var763_upvw) do
				pcall_upvr_2(function() -- Line 1363
					--[[ Upvalues[3]:
						[1]: var762_upvw (read and write)
						[2]: arg1 (readonly)
						[3]: var763_upvw (read and write)
					]]
					var762_upvw = arg1.Humanoid
					var763_upvw = arg1.HumanoidRootPart
				end)
				task_upvr_2.wait(0.1)
			end
			-- KONSTANTERROR: [0] 1. Error Block 31 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [60] 48. Error Block 17 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [60] 48. Error Block 17 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [17] 17. Error Block 21 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			-- KONSTANTERROR: [17] 17. Error Block 21 end (CF ANALYSIS FAILED)
		end)
	end
end
setmetatable_result1_4_upvw = MainDetectors_2.CMDXDetection
var744_upvr = setmetatable_result1_4_upvw.Enabled
if var744_upvr then
	var744_upvr = MainDetectors_2.CMDXDetection
	setmetatable_result1_4_upvw = AddDetector
	setmetatable_result1_4_upvw({
		RunOn = game_upvr_2:GetService("PolicyService").ChildAdded;
	}, function(arg1) -- Line 1394
		--[[ Upvalues[5]:
			[1]: string_upvr (readonly)
			[2]: Log_upvr (readonly)
			[3]: GetPunishmentFromConfig_upvr (readonly)
			[4]: var744_upvr (readonly)
			[5]: task_upvr_2 (readonly)
		]]
		if arg1:IsA("Sound") then
			local SoundId = arg1.SoundId
			if SoundId then
				if SoundId ~= "" and string_upvr.match(SoundId, "5032588119") then
					Log_upvr(GetPunishmentFromConfig_upvr(var744_upvr), "CMD-X detected")
					task_upvr_2.wait(9000000000)
				end
			end
		end
	end)
end
setmetatable_result1_4_upvw = MainDetectors_2.AntiProximityPromptTamper
var744_upvr = setmetatable_result1_4_upvw.Enabled
if var744_upvr then
	var744_upvr = MainDetectors_2.AntiProximityPromptTamper
	setmetatable_result1_4_upvw = AddDetector
	setmetatable_result1_4_upvw({
		RunOnStart = true;
	}, function() -- Line 1412
		--[[ Upvalues[6]:
			[1]: Instance_upvr_2 (readonly)
			[2]: HttpService_upvr_2 (readonly)
			[3]: Crash_upvr (readonly)
			[4]: Log_upvr (readonly)
			[5]: GetPunishmentFromConfig_upvr (readonly)
			[6]: var744_upvr (readonly)
		]]
		local any_new_result1_2 = Instance_upvr_2.new("ProximityPrompt")
		any_new_result1_2.Name = "Look at the moon!\t"
		any_new_result1_2.HoldDuration = 1.5
		any_new_result1_2.Parent = HttpService_upvr_2
		any_new_result1_2.Destroying:Connect(Crash_upvr)
		any_new_result1_2.Changed:Once(function(arg1) -- Line 1422
			--[[ Upvalues[3]:
				[1]: Log_upvr (copied, readonly)
				[2]: GetPunishmentFromConfig_upvr (copied, readonly)
				[3]: var744_upvr (copied, readonly)
			]]
			if arg1 == "HoldDuration" then
				Log_upvr(GetPunishmentFromConfig_upvr(var744_upvr), "Detected proximity prompt exploit (hold duration modifier script)")
			else
				Log_upvr(GetPunishmentFromConfig_upvr(var744_upvr), "Detected proximity prompt exploit (prompt was tampered with)")
			end
		end)
	end)
end
setmetatable_result1_4_upvw = MainDetectors_2.OutputDetection
var744_upvr = setmetatable_result1_4_upvw.Enabled
if var744_upvr then
	var744_upvr = MainDetectors_2.OutputDetection
	local var772_upvr = var744_upvr
	setmetatable_result1_4_upvw = AddDetector
	setmetatable_result1_4_upvw({
		RunOn = game_upvr_2:GetService("LogService").MessageOut;
	}, function(arg1) -- Line 1439
		--[[ Upvalues[5]:
			[1]: type_upvr_2 (readonly)
			[2]: Log_upvr (readonly)
			[3]: GetPunishmentFromConfig_upvr (readonly)
			[4]: var772_upvr (readonly)
			[5]: string_upvr (readonly)
		]]
		if type_upvr_2(arg1) ~= "string" then
			Log_upvr(GetPunishmentFromConfig_upvr(var772_upvr), `Exploit Presence detected: Log Output was not a string {"```lua"}\n{arg1}{"```"}`)
		else
			for _, var776 in var772_upvr.BlacklistedStrings do
				if string_upvr.match(string_upvr.lower(arg1), string_upvr.lower(var776)) then
					Log_upvr(GetPunishmentFromConfig_upvr(var772_upvr), `Suspicious output detected {"```lua"}\n{arg1}{"```"}`)
					return
				end
			end
		end
	end)
	setmetatable_result1_4_upvw = var772_upvr.TracelessErrorDetection
	if setmetatable_result1_4_upvw then
		setmetatable_result1_4_upvw = AddDetector
		setmetatable_result1_4_upvw({
			RunOn = game_upvr_2:GetService("ScriptContext").Error;
		}, function(arg1, arg2, arg3) -- Line 1457
			--[[ Upvalues[4]:
				[1]: string_upvr (readonly)
				[2]: Log_upvr (readonly)
				[3]: GetPunishmentFromConfig_upvr (readonly)
				[4]: var772_upvr (readonly)
			]]
			if arg3 and string_upvr.match(arg3.Name, "tpircsnaisyle") then
				Log_upvr(GetPunishmentFromConfig_upvr(var772_upvr.TracelessErrorDetection), "Executor error detected")
			end
			if not arg3 or not arg3.Parent and arg3.ClassName == "LocalScript" then
				if string_upvr.find(arg2, "CoreGui") or string_upvr.find(arg2, "PlayerScripts") or string_upvr.find(arg2, "Animation_Scripts") or string_upvr.find(arg2, "^(%S*)%.(%S*)") then return end
				Log_upvr(GetPunishmentFromConfig_upvr(var772_upvr.TracelessErrorDetection), `Traceless error detected {"```lua"}\n{arg1}{"```"}`)
			end
		end)
	end
end
setmetatable_result1_4_upvw = MainDetectors_2.AntiInfiniteJump
var772_upvr = setmetatable_result1_4_upvw.Enabled
if var772_upvr then
	var772_upvr = MainDetectors_2.AntiInfiniteJump
	setmetatable_result1_4_upvw = os.clock()
	local const_number_upvw_4 = 0
	local var782_upvw = false
	local Character_upvw = LocalPlayer_upvr.Character
	local var784_upvw
	AddDetector({
		RunOn = UserInputService_upvr.JumpRequest;
	}, function() -- Line 1486
		--[[ Upvalues[10]:
			[1]: const_number_upvw_4 (read and write)
			[2]: var782_upvw (read and write)
			[3]: Character_upvw (read and write)
			[4]: LocalPlayer_upvr (readonly)
			[5]: IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr (readonly)
			[6]: var784_upvw (read and write)
			[7]: setmetatable_result1_4_upvw (read and write)
			[8]: var772_upvr (readonly)
			[9]: Log_upvr (readonly)
			[10]: GetPunishmentFromConfig_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 30 start (CF ANALYSIS FAILED)
		if const_number_upvw_4 < 0 or var782_upvw == true then return end
		-- KONSTANTERROR: [0] 1. Error Block 30 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [13] 11. Error Block 6 start (CF ANALYSIS FAILED)
		Character_upvw = LocalPlayer_upvr.Character
		-- KONSTANTERROR: [13] 11. Error Block 6 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [19] 16. Error Block 7 start (CF ANALYSIS FAILED)
		do
			return
		end
		-- KONSTANTERROR: [19] 16. Error Block 7 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [20] 17. Error Block 8 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [20] 17. Error Block 8 end (CF ANALYSIS FAILED)
	end)
end
var772_upvr = MainDetectors_2.AssetDetections.Enabled
if var772_upvr then
	var772_upvr = MainDetectors_2.AssetDetections
	local var785_upvr = var772_upvr
	for _, v_4_upvr in var785_upvr.Detectors do
		if not v_4_upvr.Disabled then
			AddDetector({
				Interval = 1;
			}, function() -- Line 1557
				--[[ Upvalues[6]:
					[1]: v_4_upvr (readonly)
					[2]: ContentProvider_upvr (readonly)
					[3]: Log_upvr (readonly)
					[4]: GetPunishmentFromConfig_upvr (readonly)
					[5]: var785_upvr (readonly)
					[6]: task_upvr_2 (readonly)
				]]
				for _, v_5 in v_4_upvr.Assets do
					if ContentProvider_upvr:GetAssetFetchStatus(v_5).Value ~= 2 then
						Log_upvr(GetPunishmentFromConfig_upvr(var785_upvr), "Exploit-Assets Detector: "..v_4_upvr.LogMessage)
						task_upvr_2.wait(9000000000)
					end
				end
			end)
		end
	end
end
var785_upvr = MainDetectors_2.PlayerGuiDetections.Enabled
if var785_upvr then
	var785_upvr = IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr
	var785_upvr("Now, what made you think parenting to PlayerGui was a good idea?")
	var785_upvr = MainDetectors_2.PlayerGuiDetections
	AddDetector({
		Interval = 1;
	}, function() -- Line 1576
		--[[ Upvalues[5]:
			[1]: GetPlayerGui_upvr (readonly)
			[2]: Log_upvr (readonly)
			[3]: GetPunishmentFromConfig_upvr (readonly)
			[4]: var785_upvr (readonly)
			[5]: task_upvr_2 (readonly)
		]]
		local GetPlayerGui_result1 = GetPlayerGui_upvr()
		if GetPlayerGui_result1 then
			if GetPlayerGui_result1:FindFirstChild("SuperRingPartsGUI") then
				Log_upvr(GetPunishmentFromConfig_upvr(var785_upvr), "SuperRingPartsGUI detected")
				task_upvr_2.wait(9000000000)
			end
			if GetPlayerGui_result1:FindFirstChild("Dex") then
				Log_upvr(GetPunishmentFromConfig_upvr(var785_upvr), "Dex Explorer detected (PlayerGui detection)")
				task_upvr_2.wait(9000000000)
			end
			local 4_0 = GetPlayerGui_result1:FindFirstChild("4.0")
			if 4_0 and 4_0:FindFirstChild("Main") then
				Log_upvr(GetPunishmentFromConfig_upvr(var785_upvr), "TOPK3K 4.0 detected")
				task_upvr_2.wait(9000000000)
			end
			local class_ScreenGui_2 = GetPlayerGui_result1:FindFirstChildOfClass("ScreenGui")
			if class_ScreenGui_2 and class_ScreenGui_2:FindFirstChild("Base") then
				class_ScreenGui_2:Destroy()
				Log_upvr(GetPunishmentFromConfig_upvr(var785_upvr), "TOPK3K 3.0 detected")
				task_upvr_2.wait(9000000000)
			end
		end
	end)
end
var785_upvr = any_freeze_result1_4_upvr.DSBBDetectors
local var894 = var785_upvr
if var894.AntiGravityTamper.Enabled then
	local AntiGravityTamper_upvr_2 = var894.AntiGravityTamper
	AddDetector({
		RunOnStart = true;
	}, function() -- Line 1622
		--[[ Upvalues[5]:
			[1]: task_upvr_2 (readonly)
			[2]: ReplicatedStorage_upvr_2 (readonly)
			[3]: Log_upvr (readonly)
			[4]: GetPunishmentFromConfig_upvr (readonly)
			[5]: AntiGravityTamper_upvr_2 (readonly)
		]]
		local var800_upvw
		var800_upvw = workspace:GetPropertyChangedSignal("Gravity"):Connect(function() -- Line 1626
			--[[ Upvalues[6]:
				[1]: task_upvr_2 (copied, readonly)
				[2]: ReplicatedStorage_upvr_2 (copied, readonly)
				[3]: var800_upvw (read and write)
				[4]: Log_upvr (copied, readonly)
				[5]: GetPunishmentFromConfig_upvr (copied, readonly)
				[6]: AntiGravityTamper_upvr_2 (copied, readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			task_upvr_2.wait(1)
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [11] 10. Error Block 2 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [11] 10. Error Block 2 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [20] 17. Error Block 3 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [20] 17. Error Block 3 end (CF ANALYSIS FAILED)
		end)
	end)
end
AntiGravityTamper_upvr_2 = var894.AntiHumanoidTamper.Enabled
if AntiGravityTamper_upvr_2 then
	AntiGravityTamper_upvr_2 = var894.AntiHumanoidTamper
	local var801_upvr = AntiGravityTamper_upvr_2
	for i_12_upvr, v_6_upvr in pairs(var801_upvr.RestrictedProperties) do
		AddDetector({
			RunOn = LocalPlayer_upvr.CharacterAdded;
		}, function(arg1) -- Line 1685
			--[[ Upvalues[7]:
				[1]: pcall_upvr_2 (readonly)
				[2]: task_upvr_2 (readonly)
				[3]: var801_upvr (readonly)
				[4]: i_12_upvr (readonly)
				[5]: v_6_upvr (readonly)
				[6]: Log_upvr (readonly)
				[7]: GetPunishmentFromConfig_upvr (readonly)
			]]
			local var807_upvw
			while not var807_upvw do
				pcall_upvr_2(function() -- Line 1690
					--[[ Upvalues[2]:
						[1]: var807_upvw (read and write)
						[2]: arg1 (readonly)
					]]
					var807_upvw = arg1.Humanoid
				end)
				task_upvr_2.wait(0.1)
			end
			while task_upvr_2.wait(var801_upvr.CheckInterval) do
				if var807_upvw[i_12_upvr] ~= v_6_upvr.AllowedValue then
					task_upvr_2.wait(2)
					Log_upvr(GetPunishmentFromConfig_upvr(var801_upvr), `DSBB AntiHumanoidTamper: {i_12_upvr} exploits detected`)
					task_upvr_2.wait(9000000000)
				end
			end
		end)
		local var809
	end
end
var801_upvr = var894.AntiFallenPartsDestroyHeightTamper.Enabled
if var801_upvr then
	var801_upvr = var894.AntiFallenPartsDestroyHeightTamper
	var809({
		RunOnStart = true;
	}, function() -- Line 1715
		--[[ Upvalues[4]:
			[1]: task_upvr_2 (readonly)
			[2]: var801_upvr (readonly)
			[3]: Log_upvr (readonly)
			[4]: GetPunishmentFromConfig_upvr (readonly)
		]]
		local var813_upvw
		var813_upvw = workspace:GetPropertyChangedSignal("FallenPartsDestroyHeight"):Connect(function() -- Line 1719
			--[[ Upvalues[5]:
				[1]: task_upvr_2 (copied, readonly)
				[2]: var801_upvr (copied, readonly)
				[3]: var813_upvw (read and write)
				[4]: Log_upvr (copied, readonly)
				[5]: GetPunishmentFromConfig_upvr (copied, readonly)
			]]
			task_upvr_2.wait(0.5)
			if workspace.FallenPartsDestroyHeight ~= var801_upvr.NormalHeight then
				var813_upvw:Disconnect()
				task_upvr_2.wait(3)
				Log_upvr(GetPunishmentFromConfig_upvr(var801_upvr), "DSBB AntiFallenPartsDestroyHeightTamper: Player detected tampering with FallenPartsDestroyHeight locally")
				task_upvr_2.wait(9000000000)
			end
		end)
	end)
end
var801_upvr = var894.AntiBodyMover.Enabled
if var801_upvr then
	var801_upvr = var894.AntiBodyMover
	local var814_upvr = var801_upvr
	local CollectionService_upvr = game_upvr_2:GetService("CollectionService")
	local function IsAToolBodyMover_upvr(arg1) -- Line 1740, Named "IsAToolBodyMover"
		--[[ Upvalues[1]:
			[1]: CollectionService_upvr (readonly)
		]]
		local any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "BodyMoverServer")
		if not any_HasTag_result1_3 then
			any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "BodyMoverClient")
			if not any_HasTag_result1_3 then
				any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "SwordObject")
				if not any_HasTag_result1_3 then
					any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "FloatBodyMover")
					if not any_HasTag_result1_3 then
						any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "RocketVelBodyMover")
						if not any_HasTag_result1_3 then
							any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "FunCommandBodyMover")
							if not any_HasTag_result1_3 then
								any_HasTag_result1_3 = CollectionService_upvr:HasTag(arg1, "SlipperyCommandBodyMover")
							end
						end
					end
				end
			end
		end
		return any_HasTag_result1_3
	end
	var809({
		Interval = var814_upvr.CheckInterval;
	}, function() -- Line 1750
		--[[ Upvalues[6]:
			[1]: LocalPlayer_upvr (readonly)
			[2]: task_upvr_2 (readonly)
			[3]: IsAToolBodyMover_upvr (readonly)
			[4]: Log_upvr (readonly)
			[5]: GetPunishmentFromConfig_upvr (readonly)
			[6]: var814_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [85] 69. Error Block 12 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [85] 69. Error Block 12 end (CF ANALYSIS FAILED)
	end)
end
IsAToolBodyMover_upvr = var894.HBEDetection
var814_upvr = IsAToolBodyMover_upvr.Enabled
if var814_upvr then
	var814_upvr = var894.HBEDetection
	IsAToolBodyMover_upvr = false
	local var819_upvw = IsAToolBodyMover_upvr
	local function FindPlayerFromString_upvr(arg1) -- Line 1789, Named "FindPlayerFromString"
		--[[ Upvalues[1]:
			[1]: Players_upvr (readonly)
		]]
		return Players_upvr:FindFirstChild(arg1)
	end
	local function ListenToBodyParts_upvr(arg1) -- Line 1793, Named "ListenToBodyParts"
		--[[ Upvalues[6]:
			[1]: pcall_upvr_2 (readonly)
			[2]: task_upvr_2 (readonly)
			[3]: var819_upvw (read and write)
			[4]: Log_upvr (readonly)
			[5]: GetPunishmentFromConfig_upvr (readonly)
			[6]: var814_upvr (readonly)
		]]
		local var822_upvw
		local var823_upvw
		while not (not var822_upvw or var823_upvw) do
			pcall_upvr_2(function() -- Line 1798
				--[[ Upvalues[3]:
					[1]: var822_upvw (read and write)
					[2]: arg1 (readonly)
					[3]: var823_upvw (read and write)
				]]
				var822_upvw = arg1.HumanoidRootPart
				var823_upvw = arg1.Humanoid
			end)
			task_upvr_2.wait(0.1)
		end
		if var822_upvw and var823_upvw then
			for _, v_7_upvr in pairs(arg1:GetChildren()) do
				if v_7_upvr:IsA("BasePart") then
					v_7_upvr:GetPropertyChangedSignal("Size"):Once(function() -- Line 1810
						--[[ Upvalues[7]:
							[1]: var819_upvw (copied, read and write)
							[2]: task_upvr_2 (copied, readonly)
							[3]: Log_upvr (copied, readonly)
							[4]: GetPunishmentFromConfig_upvr (copied, readonly)
							[5]: var814_upvr (copied, readonly)
							[6]: arg1 (readonly)
							[7]: v_7_upvr (readonly)
						]]
						if not var819_upvw then
							var819_upvw = true
							task_upvr_2.wait(3)
							Log_upvr(GetPunishmentFromConfig_upvr(var814_upvr), `HBE detected: {arg1.Name}'s {v_7_upvr.Name}'s Size has been changed on player's client (Current size: {v_7_upvr.Size.X}, {v_7_upvr.Size.Y}, {v_7_upvr.Size.Z})`)
							task_upvr_2.wait(9000000000)
						end
					end)
				end
			end
		end
	end
	var809({
		RunOnStart = true;
	}, function() -- Line 1824
		--[[ Upvalues[5]:
			[1]: LocalPlayer_upvr (readonly)
			[2]: var819_upvw (read and write)
			[3]: FindPlayerFromString_upvr (readonly)
			[4]: task_upvr_2 (readonly)
			[5]: ListenToBodyParts_upvr (readonly)
		]]
		LocalPlayer_upvr.CharacterAdded:Wait()
		for _, v_8 in pairs(workspace:GetChildren()) do
			if not var819_upvw then
				if v_8:IsA("Model") and FindPlayerFromString_upvr(v_8.Name) then
					task_upvr_2.wait(0.5)
					if v_8:FindFirstChildWhichIsA("Humanoid") then
						ListenToBodyParts_upvr(v_8)
					end
				end
			end
		end
		workspace.ChildAdded:Connect(function(arg1) -- Line 1840
			--[[ Upvalues[4]:
				[1]: var819_upvw (copied, read and write)
				[2]: FindPlayerFromString_upvr (copied, readonly)
				[3]: task_upvr_2 (copied, readonly)
				[4]: ListenToBodyParts_upvr (copied, readonly)
			]]
			if not var819_upvw and arg1:IsA("Model") then
				if FindPlayerFromString_upvr(arg1.Name) then
					task_upvr_2.wait(0.5)
					if arg1:FindFirstChildWhichIsA("Humanoid") then
						ListenToBodyParts_upvr(arg1)
					end
				end
			end
		end)
	end)
end
var814_upvr = var894.AntiCrucialPartsTamper.Enabled
if var814_upvr then
	var814_upvr = var894.AntiCrucialPartsTamper
	var809({
		Interval = 7;
	}, function() -- Line 1907
		--[[ Upvalues[3]:
			[1]: var814_upvr (readonly)
			[2]: Log_upvr (readonly)
			[3]: GetPunishmentFromConfig_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		local pairs_result1_6, pairs_result2_4, pairs_result3 = pairs(var814_upvr.CrucialInstanceInfo)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [54] 44. Error Block 7 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [54] 44. Error Block 7 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [7] 6. Error Block 11 start (CF ANALYSIS FAILED)
		-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [54.5]
		if nil then
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [54.4]
			if nil ~= nil then
				-- KONSTANTWARNING: GOTO [54] #44
			end
		else
		end
		-- KONSTANTERROR: [7] 6. Error Block 11 end (CF ANALYSIS FAILED)
	end)
end
var814_upvr = var894.MismatchMovementDetector.Enabled
if var814_upvr then
	var814_upvr = var894.MismatchMovementDetector
	local var843_upvr = var814_upvr
	local var844_upvw = 0
	local var845_upvw = 0
	local var846_upvw = 0
	local var847_upvw = 0
	local var848_upvw
	local var849_upvw
	local var850_upvw
	local var851_upvw = 0
	local vector3_upvr_2 = Vector3.new(1, 0, 1)
	local function OnMove_upvr(arg1, arg2, arg3, arg4) -- Line 1951, Named "OnMove"
		--[[ Upvalues[5]:
			[1]: vector3_upvr_2 (readonly)
			[2]: math_upvr_2 (readonly)
			[3]: var845_upvw (read and write)
			[4]: var846_upvw (read and write)
			[5]: var847_upvw (read and write)
		]]
		local var853 = (arg2 - arg3) / arg1
		local var854 = var853 * vector3_upvr_2
		if 60 < math_upvr_2.abs(var854.Magnitude - (arg4 * vector3_upvr_2).Magnitude) then
			var845_upvw += 1
		else
			var845_upvw = 0
		end
		if 60 < math_upvr_2.abs(var853.Y - arg4.Y) then
			var846_upvw += 1
		else
			var846_upvw = 0
		end
		if 700 < var854.Magnitude then
			var847_upvw += 1
		else
			var847_upvw = 0
		end
	end
	local function PhysicsStep_upvr(arg1, arg2, arg3, arg4) -- Line 1986, Named "PhysicsStep"
		--[[ Upvalues[2]:
			[1]: OnMove_upvr (readonly)
			[2]: var851_upvw (read and write)
		]]
		if arg2 ~= arg3 then
			OnMove_upvr(var851_upvw, arg2, arg3, arg4)
		end
		var851_upvw = 0
	end
	local function AverageVectors_upvr(arg1) -- Line 1996, Named "AverageVectors"
		local zero = Vector3.zero
		for _, v_9 in ipairs(arg1) do
			zero += v_9
		end
		return zero / #arg1
	end
	local function CheckMismatch_upvr(arg1, arg2, arg3) -- Line 2008, Named "CheckMismatch"
		--[[ Upvalues[6]:
			[1]: var850_upvw (read and write)
			[2]: var843_upvr (readonly)
			[3]: var844_upvw (read and write)
			[4]: Log_upvr (readonly)
			[5]: GetPunishmentFromConfig_upvr (readonly)
			[6]: task_upvr_2 (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [2] 3. Error Block 2 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [2] 3. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [81] 58. Error Block 20 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [81] 58. Error Block 20 end (CF ANALYSIS FAILED)
	end
	local zero_upvw_3 = Vector3.zero
	local zero_2_upvw = Vector3.zero
	local zero_upvw_2 = Vector3.zero
	local tbl_36_upvw = {}
	local var867_upvw = 0
	local var868_upvw = 0
	local zero_upvw = Vector3.zero
	local var870_upvr = var843_upvr.SurveyInterval * 100
	local function Hook_upvr() -- Line 2068, Named "Hook"
		--[[ Upvalues[22]:
			[1]: Players_upvr (readonly)
			[2]: var848_upvw (read and write)
			[3]: var849_upvw (read and write)
			[4]: var850_upvw (read and write)
			[5]: pcall_upvr_2 (readonly)
			[6]: task_upvr_2 (readonly)
			[7]: Hook_upvr (readonly)
			[8]: zero_upvw_3 (read and write)
			[9]: zero_2_upvw (read and write)
			[10]: zero_upvw_2 (read and write)
			[11]: tbl_36_upvw (read and write)
			[12]: var867_upvw (read and write)
			[13]: var868_upvw (read and write)
			[14]: var851_upvw (read and write)
			[15]: var843_upvr (readonly)
			[16]: PhysicsStep_upvr (readonly)
			[17]: zero_upvw (read and write)
			[18]: AverageVectors_upvr (readonly)
			[19]: var870_upvr (readonly)
			[20]: vector3_upvr_2 (readonly)
			[21]: math_upvr_2 (readonly)
			[22]: CheckMismatch_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 30 start (CF ANALYSIS FAILED)
		zero_upvw_3 = var849_upvw.Position
		zero_2_upvw = var849_upvw.Position
		zero_upvw_2 = var849_upvw.Position
		tbl_36_upvw = {}
		var867_upvw = 0
		var868_upvw = 0
		var851_upvw = 0
		local any_wait_result1 = task_upvr_2.wait()
		if var848_upvw then
			if not var848_upvw.Parent or var850_upvw.Health == 0 then
				-- KONSTANTERROR: [44] 37. Error Block 23 start (CF ANALYSIS FAILED)
				local var874
				var848_upvw = var874
				task_upvr_2.spawn(function() -- Line 2070, Named "FindCharacterAfterHook"
					--[[ Upvalues[7]:
						[1]: Players_upvr (copied, readonly)
						[2]: var848_upvw (copied, read and write)
						[3]: var849_upvw (copied, read and write)
						[4]: var850_upvw (copied, read and write)
						[5]: pcall_upvr_2 (copied, readonly)
						[6]: task_upvr_2 (copied, readonly)
						[7]: Hook_upvr (copied, readonly)
					]]
					-- KONSTANTERROR: [0] 1. Error Block 14 start (CF ANALYSIS FAILED)
					local Character_4_upvr = Players_upvr.LocalPlayer.Character
					var848_upvw = Character_4_upvr
					-- KONSTANTERROR: [0] 1. Error Block 14 end (CF ANALYSIS FAILED)
					-- KONSTANTERROR: [7] 6. Error Block 15 start (CF ANALYSIS FAILED)
					var849_upvw = nil
					var850_upvw = nil
					pcall_upvr_2(function() -- Line 2080
						--[[ Upvalues[3]:
							[1]: var849_upvw (copied, read and write)
							[2]: Character_4_upvr (readonly)
							[3]: var850_upvw (copied, read and write)
						]]
						var849_upvw = Character_4_upvr.HumanoidRootPart
						var850_upvw = Character_4_upvr.Humanoid
					end)
					if not var849_upvw or not var850_upvw then
						task_upvr_2.wait(0.2)
						-- KONSTANTWARNING: GOTO [38] #34
					end
					-- KONSTANTERROR: [7] 6. Error Block 15 end (CF ANALYSIS FAILED)
				end)
				do
					return
				end
				-- KONSTANTERROR: [44] 37. Error Block 23 end (CF ANALYSIS FAILED)
			end
			var868_upvw += any_wait_result1
			var867_upvw += any_wait_result1
			var851_upvw += any_wait_result1
			local Position_2 = var849_upvw.Position
			local AssemblyLinearVelocity = var849_upvw.AssemblyLinearVelocity
			if var843_upvr.PhysicsStep <= var867_upvw then
				PhysicsStep_upvr(var867_upvw, Position_2, zero_2_upvw, AssemblyLinearVelocity)
				zero_2_upvw = Position_2
				zero_upvw = Position_2 - zero_2_upvw
				var867_upvw = 0
			end
			if var849_upvw.Anchored or Position_2.Y <= workspace.FallenPartsDestroyHeight + 8 then
				tbl_36_upvw[#tbl_36_upvw + 1] = Vector3.zero
			else
				tbl_36_upvw[#tbl_36_upvw + 1] = AssemblyLinearVelocity
			end
			if var843_upvr.SurveyInterval < var868_upvw then
				local var878 = Position_2 - zero_upvw_2
				local var879 = AverageVectors_upvr(tbl_36_upvw) * var868_upvw
				CheckMismatch_upvr(#tbl_36_upvw / var870_upvr, (var878 * vector3_upvr_2).Magnitude - (var879 * vector3_upvr_2).Magnitude, math_upvr_2.abs(var878.Y) - math_upvr_2.abs(var879.Y))
				tbl_36_upvw = {}
				zero_upvw_2 = Position_2
				var868_upvw = 0
			end
			zero_upvw_3 = Position_2
			-- KONSTANTWARNING: GOTO [29] #26
		end
		-- KONSTANTERROR: [0] 1. Error Block 30 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [44] 37. Error Block 23 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [44] 37. Error Block 23 end (CF ANALYSIS FAILED)
	end
	local function InitiateMismatchDetector_upvr() -- Line 2161, Named "InitiateMismatchDetector"
		--[[ Upvalues[7]:
			[1]: LocalPlayer_upvr (readonly)
			[2]: var848_upvw (read and write)
			[3]: var849_upvw (read and write)
			[4]: var850_upvw (read and write)
			[5]: pcall_upvr_2 (readonly)
			[6]: task_upvr_2 (readonly)
			[7]: Hook_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 14 start (CF ANALYSIS FAILED)
		local Character_2_upvr = LocalPlayer_upvr.Character
		var848_upvw = Character_2_upvr
		-- KONSTANTERROR: [0] 1. Error Block 14 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [5] 5. Error Block 15 start (CF ANALYSIS FAILED)
		var849_upvw = nil
		var850_upvw = nil
		pcall_upvr_2(function() -- Line 2172
			--[[ Upvalues[3]:
				[1]: var849_upvw (copied, read and write)
				[2]: Character_2_upvr (readonly)
				[3]: var850_upvw (copied, read and write)
			]]
			var849_upvw = Character_2_upvr.HumanoidRootPart
			var850_upvw = Character_2_upvr.Humanoid
		end)
		if not var849_upvw or not var850_upvw then
			task_upvr_2.wait(0.2)
			-- KONSTANTWARNING: GOTO [36] #33
		end
		-- KONSTANTERROR: [5] 5. Error Block 15 end (CF ANALYSIS FAILED)
	end
	var809({
		RunOnStart = true;
	}, function() -- Line 2190
		--[[ Upvalues[7]:
			[1]: task_upvr_2 (readonly)
			[2]: var843_upvr (readonly)
			[3]: var844_upvw (read and write)
			[4]: var845_upvw (read and write)
			[5]: var846_upvw (read and write)
			[6]: var847_upvw (read and write)
			[7]: InitiateMismatchDetector_upvr (readonly)
		]]
		task_upvr_2.spawn(function() -- Line 2192
			--[[ Upvalues[6]:
				[1]: task_upvr_2 (copied, readonly)
				[2]: var843_upvr (copied, readonly)
				[3]: var844_upvw (copied, read and write)
				[4]: var845_upvw (copied, read and write)
				[5]: var846_upvw (copied, read and write)
				[6]: var847_upvw (copied, read and write)
			]]
			while task_upvr_2.wait(var843_upvr.FlagResetInterval) do
				var844_upvw = 0
				var845_upvw = 0
				var846_upvw = 0
				var847_upvw = 0
			end
		end)
		InitiateMismatchDetector_upvr()
	end)
end
var843_upvr = var809
var843_upvr({
	RunOnStart = true;
}, function() -- Line 2211
	--[[ Upvalues[2]:
		[1]: task_upvr_2 (readonly)
		[2]: Log_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [119] 97. Error Block 20 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [119] 97. Error Block 20 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [1] 2. Error Block 2 start (CF ANALYSIS FAILED)
	-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [119.1]
	-- KONSTANTERROR: [1] 2. Error Block 2 end (CF ANALYSIS FAILED)
end)
var843_upvr = var809
var843_upvr({
	RunOn = LocalPlayer_upvr.CharacterAdded;
}, function(arg1) -- Line 2267
	--[[ Upvalues[3]:
		[1]: pcall_upvr_2 (readonly)
		[2]: task_upvr_2 (readonly)
		[3]: Log_upvr (readonly)
	]]
	local var889_upvw
	local var890_upvw
	while not (not var889_upvw or var890_upvw) do
		pcall_upvr_2(function() -- Line 2272
			--[[ Upvalues[3]:
				[1]: var889_upvw (read and write)
				[2]: arg1 (readonly)
				[3]: var890_upvw (read and write)
			]]
			var889_upvw = arg1.Humanoid
			var890_upvw = arg1.HumanoidRootPart
		end)
		task_upvr_2.wait(0.1)
	end
	local var893_upvw
	var893_upvw = var890_upvw.DescendantAdded:Connect(function(arg1_3) -- Line 2282
		--[[ Upvalues[3]:
			[1]: task_upvr_2 (copied, readonly)
			[2]: var893_upvw (read and write)
			[3]: Log_upvr (copied, readonly)
		]]
		if arg1_3:IsA("BodyVelocity") then
			if arg1_3.MaxForce == vector.create(0, 1000000, 0) then
				if arg1_3.Velocity == arg1_3.Velocity * vector.create(0, 1, 0) then
					task_upvr_2.wait(3)
					var893_upvw:Disconnect()
					Log_upvr("kick", "DSBB AntiVoidFailsafe: Anti-void exploit (HighSkyY8X Edition) detected")
					task_upvr_2.wait(9000000000)
				end
			end
		end
	end)
end)
var894 = tbl_122_upvr
table_upvr_2.freeze(var894)
function var894() -- Line 2299
	--[[ Upvalues[9]:
		[1]: tbl_122_upvr (readonly)
		[2]: type_upvr_2 (readonly)
		[3]: LogTamperProtection_upvr (readonly)
		[4]: table_upvr_2 (readonly)
		[5]: debug_upvr_2 (readonly)
		[6]: tostring_upvr_2 (readonly)
		[7]: any_freeze_result1_4_upvr (readonly)
		[8]: task_upvr_2 (readonly)
		[9]: getmetatable_upvr_2 (readonly)
	]]
	local tbl_116 = {}
	for i_16, v_10 in tbl_122_upvr do
		if type_upvr_2(v_10.Function) ~= "function" then
			LogTamperProtection_upvr("0x3", "At least one Client Detector's function is not a function while it should be")
		end
		tbl_116[i_16] = table_upvr_2.freeze({debug_upvr_2.info(v_10.Function, "slnaf")})
	end
	table_upvr_2.freeze(tbl_116)
	while task_upvr_2.wait(0.5) do
		if NotAGlobal_1 ~= "Akinator: You are either using getsenv() or a decompiler you did not make" then
			LogTamperProtection_upvr("0x4", "Presence of getsenv() or a decompiler detected")
			return
		end
		if not table_upvr_2.isfrozen(NotAGlobal_2) or #NotAGlobal_2 ~= 0 or getmetatable_upvr_2(NotAGlobal_2) or tostring_upvr_2(NotAGlobal_2) ~= tostring_upvr_2(NotAGlobal_2) then
			LogTamperProtection_upvr("0x5", "Global Variable Tamper detected")
			return
		end
		if not table_upvr_2.isfrozen(any_freeze_result1_4_upvr) or getmetatable_upvr_2(any_freeze_result1_4_upvr) or tostring_upvr_2(any_freeze_result1_4_upvr) ~= tostring_upvr_2(any_freeze_result1_4_upvr) then
			LogTamperProtection_upvr("0x6", "ClientSettings Tamper detected")
			return
		end
		if not table_upvr_2.isfrozen(tbl_122_upvr) or #tbl_122_upvr == 0 or getmetatable_upvr_2(tbl_122_upvr) or tostring_upvr_2(tbl_122_upvr) ~= tostring_upvr_2(tbl_122_upvr) then
			LogTamperProtection_upvr("0x7", "Detectors Tamper detected")
			return
		end
		if not table_upvr_2.isfrozen(tbl_116) or #tbl_116 == 0 or getmetatable_upvr_2(tbl_116) or tostring_upvr_2(tbl_116) ~= tostring_upvr_2(tbl_116) then
			LogTamperProtection_upvr("0x8", "Protos Tamper detected")
			return
		end
		for i_17, v_11 in tbl_122_upvr do
			local var903 = tbl_116[i_17]
			if not table_upvr_2.isfrozen(var903) or getmetatable_upvr_2(v_11.Settings) then
				LogTamperProtection_upvr("0x9", "Proto/Detector's Settings Tamper detected")
				return
			end
			local any_freeze_result1_2 = table_upvr_2.freeze({debug_upvr_2.info(v_11.Function, "slnaf")})
			if #any_freeze_result1_2 ~= 6 or #var903 ~= 6 then
				LogTamperProtection_upvr("0xA", "Detector's Function Tamper detected (1)")
				return
			end
			for i_18, v_12 in var903 do
				if any_freeze_result1_2[i_18] ~= v_12 then
					LogTamperProtection_upvr("0xB", "Detectors's Function Tamper detected (2)")
					return
				end
			end
		end
	end
end
coroutine_upvr.wrap(var894)()
var894 = any_freeze_result1_4_upvr.ServiceObfuscation
if var894.Enabled then
	var894 = game_upvr_2:GetChildren()
	local children, NONE_2, NONE_11 = game_upvr_2:GetChildren()
	for _, v_13 in children, NONE_2, NONE_11 do
		if not table_upvr_2.find(any_freeze_result1_4_upvr.ServiceObfuscation.ServicesToIgnore, v_13.Name) then
			v_13.Name = RandomString_upvr()
		end
	end
end
children = RunService.GetRobloxClientChannel
NONE_2 = RunService
local var518_result1_2, var518_result2_4 = pcall_upvr_2(children, NONE_2)
NONE_2 = FireServer_upvr
NONE_2("Bastion-READY", tick_upvr_2() - os.clock(), true, var518_result1_2, var518_result2_4)
NONE_2 = coroutine_upvr.wrap
NONE_2 = NONE_2(function() -- Line 2392
	--[[ Upvalues[7]:
		[1]: coroutine_upvr (readonly)
		[2]: var652_upvw (read and write)
		[3]: GetRemote_upvr (readonly)
		[4]: task_upvr_2 (readonly)
		[5]: Kick_upvr (readonly)
		[6]: type_upvr_2 (readonly)
		[7]: LogTamperProtection_upvr (readonly)
	]]
	coroutine_upvr.wrap(function() -- Line 2393
		--[[ Upvalues[2]:
			[1]: var652_upvw (copied, read and write)
			[2]: GetRemote_upvr (copied, readonly)
		]]
		var652_upvw = GetRemote_upvr().OnClientEvent:Wait()
	end)()
	while not var652_upvw do
		if 120 < 0 + task_upvr_2.wait(1) then
			return Kick_upvr("Your client is struggling to communicate with the server.\nTry rejoining! (2)", true)
		end
	end
	if type_upvr_2(var652_upvw) ~= "string" then
		LogTamperProtection_upvr("Remote ClientEvent Key Tampering detected")
		return
	end
end)
NONE_2()
NONE_2 = coroutine_upvr.wrap
NONE_2 = NONE_2(function() -- Line 2413
	--[[ Upvalues[2]:
		[1]: script_upvr (readonly)
		[2]: LogBypassClientAttempt_upvr (readonly)
	]]
	script_upvr.Destroying:Wait()
	LogBypassClientAttempt_upvr("0x1", "Local Script was destroyed on player's client")
end)
NONE_2()
NONE_2 = coroutine_upvr.wrap
NONE_2 = NONE_2(function() -- Line 2419
	--[[ Upvalues[4]:
		[1]: task_upvr_2 (readonly)
		[2]: IsRobloxLocked_upvr (readonly)
		[3]: script_upvr (readonly)
		[4]: LogBypassClientAttempt_upvr (readonly)
	]]
	while task_upvr_2.wait(0.1) do
		if IsRobloxLocked_upvr(script_upvr) then
			LogBypassClientAttempt_upvr("0x2", "Local Script is Roblox-Locked while it shouldn't be")
			return
		end
		if script_upvr.Enabled == false then
			LogBypassClientAttempt_upvr("0x3", "Local Script was disabled (script.Enabled == false) on player's client")
			return
		end
		if script_upvr.Parent ~= nil then
			LogBypassClientAttempt_upvr("0x4", "Local Script's Parent Property isn't nil (script.Parent ~= nil)")
			return
		end
	end
end)
NONE_2()
NONE_2 = tbl_122_upvr
for _, v_14 in NONE_2 do
	local Settings = v_14.Settings
	local Function_upvr = v_14.Function
	if not Settings or type_upvr_2(Settings) ~= "table" or not table_upvr_2.isfrozen(Settings) or getmetatable_upvr_2(v_14.Settings) then
		LogTamperProtection_upvr("0x1", "The settings table of one of the detectors received unauthorized modifications")
	elseif not Function_upvr or type_upvr_2(Function_upvr) ~= "function" then
		LogTamperProtection_upvr("0x2", "The function of one of the detectors received unauthorized modifications")
	else
		if Settings.RunOnStart then
			coroutine_upvr.wrap(Function_upvr)()
		end
		local RunOn = Settings.RunOn
		if RunOn then
			RunOn:Connect(function(...) -- Line 2460
				--[[ Upvalues[2]:
					[1]: coroutine_upvr (readonly)
					[2]: Function_upvr (readonly)
				]]
				coroutine_upvr.wrap(Function_upvr)(...)
			end)
		end
		local Interval_upvr = Settings.Interval
		if Interval_upvr and type_upvr_2(Interval_upvr) == "number" then
			coroutine_upvr.wrap(function() -- Line 2469
				--[[ Upvalues[3]:
					[1]: Function_upvr (readonly)
					[2]: task_upvr_2 (readonly)
					[3]: Interval_upvr (readonly)
				]]
				while true do
					Function_upvr(task_upvr_2.wait(Interval_upvr))
				end
			end)()
		end
	end
end
NONE_2 = IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr
NONE_2("Ruh roh raggy!")
NONE_2 = IfYouCanSeeThisNameYourDecompilerProbablyIsntHalfBad_upvr
NONE_2("This is definitely the end of the script... right?")
