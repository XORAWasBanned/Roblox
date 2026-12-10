--!nonstrict
--==============================================================================
-- Bubble Anti-Cheat — readable reconstruction
-- PART 1 / 8 : Core runtime
--
-- Behaviour is unchanged. Only names, structure and paste-damage are fixed.
--==============================================================================

local Bubble = {}

local StringByte   = string.byte
local StringChar   = string.char
local StringFormat = string.format
local StringGsub   = string.gsub
local StringRep    = string.rep
local StringFind   = string.find
local TableUnpack  = table.unpack
local Select       = select
local BitAnd       = bit32.band
local BitOr        = bit32.bor
local BitXor       = bit32.bxor
local BitNot       = bit32.bnot
local BitRshift    = bit32.rshift
local TableInsert = table.insert

--------------------------------------------------------------------------------
-- Shared mutable cell.
-- Replaces the obfuscator's self-referencing holder { [1]=Value, [2]=self, [3]=1 }.
-- Slots 2 and 3 were decoration: the only reader (bait_call_great_hook) resolves
-- to Cell.Value = true, so dropping them is behaviour-preserving.
--------------------------------------------------------------------------------
local function Cell(Value)
    return { Value = Value }
end
Bubble.Cell = Cell

--------------------------------------------------------------------------------
-- Varargs plumbing.
-- BoxValues/UnboxValues is an identity pair, not a data structure. It survives
-- only where a value list has to cross a dispatcher boundary.
--------------------------------------------------------------------------------
function Bubble.BoxValues(...)
    return { Values = { ... }, Count = Select("#", ...) }
end

function Bubble.UnboxValues(Box)
    return TableUnpack(Box.Values, 1, Box.Count)
end

function Bubble.StoreVarargs(Target, StartIndex, ...)
    local Values = { ... }
    for Offset = 1, Select("#", ...) do
        Target[StartIndex + Offset - 1] = Values[Offset]
    end
end

--------------------------------------------------------------------------------
-- Generic-for normaliser.
-- Luau's generic for honours __iter and falls back to pairs; this reproduces
-- that resolution explicitly so the probes can observe it.
--------------------------------------------------------------------------------
do
    local Type         = type
    local GetMetatable = getmetatable
    local Pairs        = pairs

    function Bubble.GenericIterator(Iterator, State, Control)
        if Type(Iterator) ~= "function" then
            local Metatable = GetMetatable(Iterator)
            if Metatable ~= nil and Metatable.__iter ~= nil then
                return Metatable.__iter(Iterator)
            end
            local Call = Metatable and Metatable.__call
            if Call == nil and Type(Iterator) == "table" then
                return Pairs(Iterator)
            end
        end
        return Iterator, State, Control
    end
end

--------------------------------------------------------------------------------
-- String decoders.
-- NOTE: the two XOR variants are NOT interchangeable. The primary walks the key
-- backwards, the alternate walks it forwards. That asymmetry is intentional.
--------------------------------------------------------------------------------
function Bubble.MakeXorDecoder()
    return function(Encoded, Key)
        local KeyLength = #Key
        local Output = ""
        for Index = 1, #Encoded do
            local EncodedByte = StringByte(Encoded, Index)
            local KeyIndex    = KeyLength - ((Index - 1) % KeyLength) -- reverse walk
            local KeyByte     = StringByte(Key, KeyIndex)
            Output = Output .. StringChar(BitXor(EncodedByte, KeyByte))
        end
        return Output
    end
end

function Bubble.MakeXorDecoderAlt()
    return function(Encoded, Key)
        local KeyLength = #Key
        local Output = ""
        for Index = 1, #Encoded do
            local EncodedByte = StringByte(Encoded, Index)
            local KeyIndex    = ((Index - 1) % KeyLength) + 1         -- forward walk
            local KeyByte     = StringByte(Key, KeyIndex)
            Output = Output .. StringChar(BitXor(EncodedByte, KeyByte))
        end
        return Output
    end
end

-- Base85, 5 chars -> 4 bytes. Alphabet repaired: your paste had spaces injected.
local Base85Alphabet =
    "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"

function Bubble.MakeBase85Decoder()
    local function DecodeGroup(Group)
        local Accumulator = 0
        for Position = 1, 5 do
            local Character = Group:sub(Position, Position)
            Accumulator = Accumulator * 85 + (StringFind(Base85Alphabet, Character, 1, true) - 1)
        end
        return StringChar(
            BitRshift(Accumulator, 24),
            BitAnd(BitRshift(Accumulator, 16), 255),
            BitAnd(BitRshift(Accumulator, 8), 255),
            BitAnd(Accumulator, 255)
        )
    end

    return function(Encoded)
        local Remainder = #Encoded % 5
        if Remainder == 0 then
            -- Original ended in :sub(1, -1), which is the identity.
            return (StringGsub(Encoded, ".....", DecodeGroup))
        end
        local Padding = 5 - Remainder
        Encoded = Encoded .. StringRep("~", Padding)
        local Decoded = StringGsub(Encoded, ".....", DecodeGroup)
        return Decoded:sub(1, -(Padding + 1))
    end
end

--------------------------------------------------------------------------------
-- Detection-name encoders.
-- These produce the scrambled strings pushed into the shared name list.
--------------------------------------------------------------------------------

-- Shift every byte by +100. No modulo: inputs are assumed to stay under 156.
function Bubble.ShiftStringBytes(Input)
    local Output = ""
    for Character in Input:gmatch(".") do
        Output = Output .. StringChar(StringByte(Character) + 100)
    end
    return Output
end

-- Layout: "%03d." % Key, then for each byte: "%03d." % ((Byte+Key)%256) .. Random(10,99)
-- The trailing two digits are noise; the leading triplet is the shift key.
function Bubble.EncodeDottedBytes(Input)
    local Key = math.random(5, 35)
    local Output = StringFormat("%03d.", Key)
    for Character in Input:gmatch(".") do
        local Shifted = (StringByte(Character) + Key) % 256
        Output = Output .. StringFormat("%03d.", Shifted) .. tostring(math.random(10, 99))
    end
    return Output
end

-- Eight random codepoints in [19000, 99999], used as instance names.
-- Kept as-is: the range includes the UTF-16 surrogate block, which utf8.char
-- rejects. That is a latent bug in the original, not a transcription error.
function Bubble.RandomCharacterString()
    local Output = ""
    for _ = 1, 8 do
        Output = Output .. utf8.char(math.random(19000, 99999))
    end
    return Output
end

--------------------------------------------------------------------------------
-- Tripwires.
-- Each of these is expected to RAISE on a clean VM. Success means a hook.
--------------------------------------------------------------------------------
function Bubble.AssertTrue()
    assert(true)
end

function Bubble.AssertFalse()
    assert(false)
end

function Bubble.TripInvalidCompare()
    return {} > 5
end

-- Two tables whose __newindex points at each other. Assigning to either raises
-- "'__newindex' chain too long; possible loop". If it returns, __newindex was bypassed.
-- This is a plain function, NOT a closure factory (your file mislabels it).
function Bubble.SetupNewindexTrigger()
    local Outer = {}
    local Inner = {}
    setmetatable(Outer, { __newindex = Inner })
    setmetatable(Inner, { __newindex = Outer })
    Outer.trigger = true
end

--------------------------------------------------------------------------------
-- No-ops.
-- Six DISTINCT function identities. They are compared / passed as callbacks, so
-- collapsing them into one would change observable behaviour. Names reflect use.
--------------------------------------------------------------------------------
function Bubble.SwallowError()       end -- noop_ob : xpcall message handler
function Bubble.EmptyThreadBody()    end -- noop_kb : task.spawn payload for debug.info
function Bubble.EmptySpawnBody()     end -- noop_x  : task.spawn payload, main loop
function Bubble.IgnoreErrorA()       end -- noop_la : ScriptContext.Error, first pass
function Bubble.IgnoreErrorB()       end -- noop_ja : ScriptContext.Error, second pass
function Bubble.IgnoreProbeResult()  end -- noop_xb : string tamper probe callback

--------------------------------------------------------------------------------
-- Constant-cache arithmetic — DEAD CODE.
-- Nothing in the reachable call graph invokes any of these. Kept, not deleted.
-- The MBA padding was folded back to the plain operation; each identity was
-- re-derived by hand over 32-bit two's complement before folding.
-- Two could NOT be verified against your paste and are retained verbatim below.
--------------------------------------------------------------------------------
local MemoCaches = { Sd = {}, Gd = {}, Kd = {}, Md = {}, Yd = {}, Ed = {} }
Bubble.MemoCaches = MemoCaches

local function Memo(Cache, Id, Value)
    Cache[Id] = Value
    return Value
end

function Bubble.MemoSubtractSd(X, Y, Id)      return Memo(MemoCaches.Sd, Id, X - Y) end                  -- xd
function Bubble.MemoBitOrSd(X, Y, Id)         return Memo(MemoCaches.Sd, Id, BitOr(X, Y)) end            -- wd
function Bubble.MemoMulSubSd(X, Y, Z, Id)     return Memo(MemoCaches.Sd, Id, X * (Y - BitXor(3872, Z))) end -- vd
function Bubble.MemoStoreSd(Value, Id)        return Memo(MemoCaches.Sd, Id, Value) end                  -- td

function Bubble.MemoBitAndGd(X, Y, Id)        return Memo(MemoCaches.Gd, Id, BitAnd(X, Y)) end           -- id
function Bubble.MemoBitXorGd(X, Y, Id)        return Memo(MemoCaches.Gd, Id, BitXor(X, Y)) end           -- jd
function Bubble.MemoBitOrXorKeyGd(X, Y, Id)   return Memo(MemoCaches.Gd, Id, BitOr(X, BitXor(31425, Y))) end -- kd
function Bubble.MemoMulXorKeyGd(X, Y, Id)     return Memo(MemoCaches.Gd, Id, BitXor(52631, X) * Y) end   -- ld

function Bubble.MemoAddKd(X, Y, Id)           return Memo(MemoCaches.Kd, Id, X + Y) end                  -- Od
function Bubble.MemoBitXorKeyKd(X, Y, Id)     return Memo(MemoCaches.Kd, Id, BitXor(BitXor(32049, X), Y)) end -- Nd
function Bubble.MemoStoreKd(Value, Id)        return Memo(MemoCaches.Kd, Id, Value) end                  -- Ld

function Bubble.MemoBitAndMd(X, Y, Id)        return Memo(MemoCaches.Md, Id, BitAnd(X, Y)) end           -- qd
function Bubble.MemoBitXorConstMd(X, Id)      return Memo(MemoCaches.Md, Id, BitXor(X, 55763)) end       -- pd
function Bubble.MemoAddXorKeyMd(X, Y, Id)     return Memo(MemoCaches.Md, Id, BitXor(13787, X) + Y) end   -- nd
function Bubble.MemoAdd3XorKeyMd(X, Y, Z, Id)                                                            -- rd
    return Memo(MemoCaches.Md, Id, BitXor(26237, X) + BitXor(11071, Y) + BitXor(22956, Z))
end

function Bubble.MemoSubtractYd(X, Y, Id)      return Memo(MemoCaches.Yd, Id, X - Y) end                  -- Dd
function Bubble.MemoAddSubYd(X, Y, Z, Id)     return Memo(MemoCaches.Yd, Id, X + Y - Z) end              -- Cd
function Bubble.MemoStoreYd(Value, Id)        return Memo(MemoCaches.Yd, Id, Value) end                  -- zd

function Bubble.MemoAddEd(X, Y, Id)           return Memo(MemoCaches.Ed, Id, X + Y) end                  -- Jd
function Bubble.MemoMulEd(X, Y, Id)           return Memo(MemoCaches.Ed, Id, X * Y) end                  -- Hd
function Bubble.MemoBitAndEd(X, Y, Id)        return Memo(MemoCaches.Ed, Id, BitAnd(X, Y)) end           -- Id
function Bubble.MemoBitOrEd(X, Y, Id)         return Memo(MemoCaches.Ed, Id, BitOr(X, Y)) end            -- Gd

-- Decoder memoisers (also unreferenced).
function Bubble.MemoXorDecodeGd(A, B, Id)     return Memo(MemoCaches.Gd, Id, Bubble.MakeXorDecoder(A, B)) end    -- hd
function Bubble.MemoXorDecodeMd(A, B, Id)     return Memo(MemoCaches.Md, Id, Bubble.MakeXorDecoder(A, B)) end    -- od
function Bubble.MemoXorDecodeKd(A, B, Id)     return Memo(MemoCaches.Kd, Id, Bubble.MakeXorDecoderAlt(A, B)) end -- Md
function Bubble.MemoXorDecodeYd(A, B, Id)     return Memo(MemoCaches.Yd, Id, Bubble.MakeXorDecoderAlt(A, B)) end -- Bd
function Bubble.MemoXorDecodeSd(A, B, Id)     return Memo(MemoCaches.Sd, Id, Bubble.MakeXorDecoderAlt(A, B)) end -- ud
function Bubble.MemoXorDecodeEd(A, B, Id)     return Memo(MemoCaches.Ed, Id, Bubble.MakeXorDecoderAlt(A, B)) end -- Fd

-- ⚠ UNVERIFIED — retained verbatim.
-- Pd: header claims bor(x, sub(bxor(y,30674), bxor(z,30517))), but the pasted
-- expression reduces to 2*N - 3*bor(...) with N = 2^32-1. A coefficient was lost
-- in transcription. Do not "simplify" this one until you re-dump it.
function Bubble.MemoCompositeKd(X, Y, Z, Id)
    local A = BitXor(30674, Y)
    local C = A - BitXor(30517, Z)
    return Memo(MemoCaches.Kd, Id,
        -A + (2 * BitAnd(BitNot(C), BitNot(X))) + A - BitOr(C, X))
end

-- ⚠ UNVERIFIED — retained verbatim.
-- Ad: header claims mul(x, bor(y,z)); the pasted expression reduces to x*bor(y,z) - (2^32-1).
function Bubble.MemoMulBorYd(X, Y, Z, Id)
    local O = BitOr(Y, Z)
    local T = BitAnd(BitAnd(BitNot(X), O), Y) * BitAnd(BitNot(O), X)
    return Memo(MemoCaches.Yd, Id,
        T
        + (Z + (2 * BitOr(X, Y) + -T) + -X)
        + -2 * BitXor(BitAnd(Y, Z), BitNot(Y))
        + -2 * Y
        + BitXor(BitNot(Y), Z)
        + BitAnd(BitNot(O), X) * BitAnd(BitNot(X), O)
        + BitXor(BitNot(X), Y)
        + BitAnd(O, X) * BitOr(O, X))
end

--==============================================================================
-- PART 2 / 8 : Signal validation & humanoid monitoring
--
-- Context is the shared dependency record that the original passed as positional
-- bundle cells. It is built once by the main loop (Part 8).
--
--   Context.Report                    -> kick_player
--   Context.TypeOf                    -> typeof
--   Context.SafeResume                -> coroutine.create + resume, returns Ok, Error
--   Context.CheckAssertHooks          -> assert(true)/assert(false) probe pair
--   Context.CheckFunctionEnvironment  -> setfenv / debug.info probe
--   Context.IsCFunctionSource         -> debug.info(fn, "s") == "[C]" or "=[C]"
--==============================================================================

--------------------------------------------------------------------------------
-- Validates one member of an Instance and probes it for hooking.
--
-- The repeated `Instance[MemberName]` reads are DELIBERATE: the original re-reads
-- the member before every check so a hooked __index that returns different values
-- per access is caught. Do not hoist them into a single local.
--------------------------------------------------------------------------------
function Bubble.ValidateSignalMember(Context, Instance, MemberName, ExpectedType)
    local Report = Context.Report

    if not Context.CheckAssertHooks() then
        Report("The great trolling of 2026")
    end

    local Member = Instance[MemberName]
    assert(Member ~= nil, "Did not return any value")
    assert(Context.TypeOf(Member) == ExpectedType,
        "Wrong type: " .. Context.TypeOf(Instance[MemberName]))

    if ExpectedType == "RBXScriptSignal" then
        if not Instance[MemberName].Connect then
            Report("Failed to index metamethod")
        end
        if not Instance[MemberName].ConnectParallel then
            Report("Where is ConnectParallel")
        end
        if not Instance[MemberName].Wait then
            Report("And i said to him, doctor why am i detected?")
        end
        if not Instance[MemberName].Once then
            Report("I have no words for you bro")
        end

        -- Probe 1: calling a signal must raise "attempt to call a RBXScriptSignal".
        local CallOk, CallError = Context.SafeResume(function()
            return Instance[MemberName]()
        end)

        -- Probe 2: Connect with a string must raise "invalid argument #1 to 'Connect'".
        -- Dot-call is intentional; colon form would pass a valid self and change the error.
        local ConnectOk, ConnectError = Context.SafeResume(function()
            return Instance[MemberName].Connect("Test")
        end)

        -- Probe 3: an uppercased member name must NOT resolve on a real Instance.
        local UpperOk = Context.SafeResume(function()
            return Instance[string.upper(tostring(MemberName))]
        end)

        if UpperOk then
            Report("W hooks")
        end
        if ConnectOk then
            Report("Noob")
        end
        if not StringFind(tostring(ConnectError), "invalid argument #1 to 'Connect'") then
            -- Faithful: the original concatenates the raw error. If Connect succeeded
            -- ConnectError is nil and this line raises. Latent bug, preserved.
            Report("Skibidi got " .. ConnectError)
        end
        if CallOk then
            Report("Why is you dtc")
        end
        if not StringFind(tostring(CallError), "attempt to call a RBXScriptSignal") then
            Report("W RBXScriptSignal hook")
        end
        return
    end

    if ExpectedType == "function" then
        if Context.IsCFunctionSource(Member) then
            Context.CheckFunctionEnvironment(Member)
        end
    end
end

--------------------------------------------------------------------------------
-- Humanoid property monitors.
--
-- Wrong-case reads ("walkSpeed", "walkspeed") are tripwires: on a clean client
-- they raise, and the signal system swallows the error. If a hook makes them
-- resolve, the comparison fires. Case is preserved exactly.
--------------------------------------------------------------------------------
function Bubble.MonitorHumanoidProperties(Context, Character)
    local Report   = Context.Report
    local Humanoid = Character:WaitForChild("Humanoid")

    local function CheckWalkSpeed()
        if Humanoid["walkSpeed"] ~= Humanoid["WalkSpeed"] then
            Report("Nice change. [0x1]")
        end
        if 25 < Humanoid["WalkSpeed"] then
            Report("Unauthorized action [0x2]")
        end
        if Humanoid["walkspeed"] ~= nil then
            Report("Nice change. [0x3]")
        end
        Context.SafeResume(function()
            Humanoid["WalkSpeed"] = 16
        end)
    end

    local function CheckJumpPower()
        if Humanoid["jumpPower"] ~= Humanoid["JumpPower"] then
            Report("Nice change. [0x1]")
        end
        if Humanoid["jumppower"] ~= nil then
            Report("Nice change. [0x3]")
        end
        if 50 < Humanoid["JumpPower"] then
            Report("Unauthorized action [0x4]")
        end
        Context.SafeResume(function()
            Humanoid["JumpPower"] = 35
        end)
    end

    local function CheckHipHeight()
        if Humanoid["hipHeight"] ~= Humanoid["HipHeight"] then
            Report("Nice change. [0x1]")
        end
        if Humanoid["hipheight"] ~= nil then
            Report("Nice change. [0x3]")
        end
        if 5 < Humanoid["HipHeight"] then
            Report("Unauthorized action [0x3]")
        end
    end

    local function CheckJumpHeight()
        if Humanoid["jumpHeight"] ~= Humanoid["JumpHeight"] then
            Report("Nice change. [0x1]")
        end
        if Humanoid["jumpheight"] ~= nil then
            Report("Nice change. [0x3]")
        end
        if 10 < Humanoid["JumpHeight"] then
            Report("Unauthorized action [0x5]")
        end
    end

    -- Validation order (from the dispatcher): WalkSpeed, JumpPower, HipHeight, JumpHeight.
    local function Validate(PropertyName, ExpectedType)
        local Ok, Error = Context.SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Humanoid, PropertyName, ExpectedType)
        end)
        if not Ok then
            if Error then
                Report(Error)
            else
                Report("Unknown.")
            end
        end
    end

    Validate("WalkSpeed", "number")
    Validate("JumpPower", "number")
    Validate("HipHeight", "number")
    Validate("JumpHeight", "number")
    Validate("GetPropertyChangedSignal", "function")

    -- Connection order differs from validation order: WalkSpeed, HipHeight, JumpPower, JumpHeight.
    -- The trailing NUL in each property name is intentional anti-hook bait. Keep it.
    Humanoid:GetPropertyChangedSignal("WalkSpeed\0"):Connect(CheckWalkSpeed)
    Humanoid:GetPropertyChangedSignal("HipHeight\0"):Connect(CheckHipHeight)
    Humanoid:GetPropertyChangedSignal("JumpPower\0"):Connect(CheckJumpPower)
    Humanoid:GetPropertyChangedSignal("JumpHeight\0"):Connect(CheckJumpHeight)
end

--------------------------------------------------------------------------------
-- Standalone variants used outside the monitor (same bodies, explicit Humanoid).
--------------------------------------------------------------------------------
function Bubble.CheckWalkSpeedOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["walkSpeed"] ~= Humanoid["WalkSpeed"] then Report("Nice change. [0x1]") end
    if 25 < Humanoid["WalkSpeed"] then Report("Unauthorized action [0x2]") end
    if Humanoid["walkspeed"] ~= nil then Report("Nice change. [0x3]") end
    Context.SafeResume(function() Humanoid["WalkSpeed"] = 16 end)
end

function Bubble.CheckJumpPowerOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["jumpPower"] ~= Humanoid["JumpPower"] then Report("Nice change. [0x1]") end
    if Humanoid["jumppower"] ~= nil then Report("Nice change. [0x3]") end
    if 50 < Humanoid["JumpPower"] then Report("Unauthorized action [0x4]") end
    Context.SafeResume(function() Humanoid["JumpPower"] = 35 end)
end

function Bubble.CheckHipHeightOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["hipHeight"] ~= Humanoid["HipHeight"] then Report("Nice change. [0x1]") end
    if Humanoid["hipheight"] ~= nil then Report("Nice change. [0x3]") end
    if 5 < Humanoid["HipHeight"] then Report("Unauthorized action [0x3]") end
end

function Bubble.CheckJumpHeightOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["jumpHeight"] ~= Humanoid["JumpHeight"] then Report("Nice change. [0x1]") end
    if Humanoid["jumpheight"] ~= nil then Report("Nice change. [0x3]") end
    if 10 < Humanoid["JumpHeight"] then Report("Unauthorized action [0x5]") end
end

--------------------------------------------------------------------------------
-- WalkSpeed monitor bootstrap (walkspeed_change_monitor).
--------------------------------------------------------------------------------
function Bubble.SetupWalkSpeedMonitor(Context, Character, NameList, EncodeName)
    table.insert(NameList, EncodeName("WalkSpeedChange"))
    Character.CharacterAdded:Connect(function(NewCharacter)
        Bubble.MonitorHumanoidProperties(Context, NewCharacter)
    end)
end

--==============================================================================
-- PART 3A / 8 : Environment & hook detection
--==============================================================================

--------------------------------------------------------------------------------
-- Small factories kept in factory form: the returned closure IS the payload
-- (it gets handed to xpcall / SafeResume / Connect).
--------------------------------------------------------------------------------

-- xc : sandbox_setfenv
function Bubble.SandboxSetfenv(TargetFunction)
    return function()
        setfenv(TargetFunction, {})
    end
end

-- Rb : call_and_store
-- getfenv(2) is deliberate: level 2 is the CALLER of this closure, which is how
-- the message-handler trick captures whoever raised the error.
function Bubble.CallAndStore(TargetCell, GetEnvironment)
    return function()
        TargetCell.Value = GetEnvironment(2)
    end
end

-- Nb : invoke_indexed_with_args
-- Dot-call and bare unpack are intentional; both are part of what is measured.
function Bubble.InvokeIndexedWithArgs(TargetTable, MethodName, Arguments)
    return function()
        return TargetTable[MethodName](TableUnpack(Arguments))
    end
end

-- Qb : wait_tostring_probe
function Bubble.WaitTostringProbe(TaskLib)
    return function()
        return tostring(TaskLib.wait())
    end
end

-- Pb : tostring_wrapper
function Bubble.TostringWrapper(TargetCell)
    return function()
        return tostring(TargetCell.Value)
    end
end

--------------------------------------------------------------------------------
-- o : debug_info_source_check
--------------------------------------------------------------------------------
function Bubble.IsCFunctionSource(DebugLib, TargetFunction)
    if DebugLib.info(TargetFunction, "s") == "[C]" then
        return true
    end
    return DebugLib.info(TargetFunction, "s") == "=[C]"
end

--------------------------------------------------------------------------------
-- bb : debug_info_function_check
-- The NUL in "f\0" is bait for a hooked debug.info that string-matches the option.
--------------------------------------------------------------------------------
function Bubble.ProbeCallerInfo(DebugLib)
    return DebugLib.info(2, "f\0")
end

--------------------------------------------------------------------------------
-- G : assert_check_pair  (main-loop alias: check_assert_hooks)
-- ALWAYS returns true. Both probe results are discarded by empty branches in the
-- original; the calls are kept because they still exercise a hooked assert.
--------------------------------------------------------------------------------
function Bubble.CheckAssertHooks(Context)
    local OkTrue  = Context.SafeResume(Bubble.AssertTrue)
    local OkFalse = Context.SafeResume(Bubble.AssertFalse)
    -- original: if not OkTrue then else if OkFalse then else end end  (no bodies)
    return true
end

--------------------------------------------------------------------------------
-- O : debug_env_check  (main-loop alias: check_function_environment)
-- Four duplicated tails in the original, every one of them `return true`.
--------------------------------------------------------------------------------
function Bubble.CheckFunctionEnvironment(Context, TargetFunction)
    local Report = Context.Report

    if not Context.IsCFunctionSource(TargetFunction) then
        Report("Wrong, next. [0x30]")
    end

    if Context.Debug.info(TargetFunction, "l") ~= -1 then
        Report("Number. no [0x12F]")
    end

    local Ok, Error = Context.SafeResume(Bubble.SandboxSetfenv(TargetFunction))
    if Ok then
        Report("Fail. [0x99A]")
    end
    if not StringFind(tostring(Error), "cannot change environment") then
        Report("Fail. [0x33F]")
    end
    return true
end

--------------------------------------------------------------------------------
-- Sb : state_machine_definition_probe
-- Builds an obscure Instance and hands it to a function that is expected to
-- raise, so the xpcall message handler can capture getfenv(2).
-- NOTE: the first bundle cell (u691[1] / u374[15]) is not pinned down by the dump.
--------------------------------------------------------------------------------
function Bubble.ProbeStateMachineDefinition(ProbeFunction, InstanceLib)
    return function()
        return ProbeFunction(InstanceLib.new("StateMachineTransitionDefinition"))
    end
end

--------------------------------------------------------------------------------
-- kb : global_func_env_check
--------------------------------------------------------------------------------
function Bubble.CheckGlobalFunctionEnvironment(Context)
    local CapturedEnvironment = Cell(nil)

    Context.ProtectedCall(
        Bubble.ProbeStateMachineDefinition(Context.ProbeTarget, Context.Instance),
        Bubble.CallAndStore(CapturedEnvironment, Context.Getfenv)
    )

    local Environment = CapturedEnvironment.Value
    if Environment["getgenv"] then
        Context.Report(122)
        return
    end
    if Environment["print"] ~= print then
        Context.Report(122)
        return
    end
    if Environment["getfenv"] ~= Context.ReferenceGetfenv then
        Context.Report(122)
        return
    end
end

--------------------------------------------------------------------------------
-- gb : getrenv_integrity_check
-- Compares three environments: the running thread's, a freshly spawned thread's,
-- and assert's. The original nests this under six duplicated opaque branches;
-- all reachable paths execute the same five checks in this order.
--------------------------------------------------------------------------------
function Bubble.CheckRobloxGlobalEnvironment(Context)
    local Report    = Context.Report
    local DebugLib  = Context.Debug
    local Getfenv   = Context.Getfenv

    local RunningEnvironment = Getfenv(DebugLib.info(Context.Coroutine.running(), 0, "f"))
    local SpawnedThread      = Context.Task.spawn(Bubble.EmptyThreadBody)
    local SpawnedEnvironment = Getfenv(DebugLib.info(SpawnedThread, 0, "f"))
    local AssertEnvironment  = Getfenv(DebugLib.info(assert, "f"))

    if RunningEnvironment ~= SpawnedEnvironment then
        Report("Mismatch #1 mkay?")
    end
    if SpawnedEnvironment ~= AssertEnvironment then
        Report("Mismatch #2 mkay?")
    end
    if AssertEnvironment ~= RunningEnvironment then
        Report("Mismatch #3 mkay?")
    end

    if RunningEnvironment["getrenv"] then
        Report(11)
    end
    if SpawnedEnvironment["getrenv"] then
        Report(21)
    end
    if AssertEnvironment["getrenv"] then
        Report(32)
    end
end

--------------------------------------------------------------------------------
-- Mb : hookfunction_table_check   (__newindex side of the proxy)
-- Lb : numeric_loop_probe         (__index side of the proxy)
-- Both walk stack levels 1..8 looking for an environment carrying hookfunction.
--------------------------------------------------------------------------------
function Bubble.ScanStackForHookfunction(Context, FlagCell)
    for Level = 1, 8 do
        local Ok, Environment = Context.SafeResume(Context.Getfenv, Level)
        if Ok and Context.TypeOf(Environment) == "table"
            and rawget(Environment, "hookfunction") ~= nil then
            FlagCell.Value = true
            break
        end
    end
end

function Bubble.HookfunctionTableCheck(Context, FlagCell)
    return function(TargetTable, Key, Value)
        Bubble.ScanStackForHookfunction(Context, FlagCell)
        rawset(TargetTable, Key, Value)
    end
end

function Bubble.NumericLoopProbe(Context, FlagCell)
    return function(TargetTable, Key)
        Bubble.ScanStackForHookfunction(Context, FlagCell)
        return rawget(TargetTable, Key)
    end
end

--------------------------------------------------------------------------------
-- hb : larp_check_setup
-- A proxy table whose __index/__newindex both scan the stack. Reading then
-- writing "poke" runs both scanners.
--------------------------------------------------------------------------------
function Bubble.SetupRawAccessHooks(Context)
    local FlagCell = Cell(false)
    local Proxy = setmetatable({}, {
        __index    = Bubble.NumericLoopProbe(Context, FlagCell),
        __newindex = Bubble.HookfunctionTableCheck(Context, FlagCell),
    })

    local _ = Proxy["poke"]
    Proxy["poke"] = true

    if FlagCell.Value then
        Context.Report("bro dtc dtc lol dtc")
    end
    return FlagCell.Value
end

--------------------------------------------------------------------------------
-- nb : hookfunction_newindex_check
-- Both tripwires must RAISE. Success means the metamethod chain was bypassed.
--------------------------------------------------------------------------------
function Bubble.CheckNewindexHookfunction(Context)
    local Report = Context.Report

    local NewindexOk, NewindexError = Context.SafeResume(Bubble.SetupNewindexTrigger)
    local CompareOk,  CompareError  = Context.SafeResume(Bubble.TripInvalidCompare)

    if NewindexOk then
        Report("Hookfunction [0x1]")
    end
    if CompareOk then
        Report("Hookfunction [0x2]")
    end
    if not StringFind(tostring(NewindexError), "'__newindex' chain too long; possible loop") then
        Report("Hookfunction [0x3]")
    end
    if not StringFind(tostring(CompareError), "attempt to compare number < table") then
        Report("Hookfunction [0x4]")
    end
end

--------------------------------------------------------------------------------
-- ib : security_string_check
-- Calls Table[Method](...) and inspects the error text for executor blocklists.
--------------------------------------------------------------------------------
function Bubble.CheckBlockedFunctionCall(Context, TargetTable, MethodName, ...)
    local Arguments = { ... }

    local _, Error = xpcall(
        Bubble.InvokeIndexedWithArgs(TargetTable, MethodName, Arguments),
        Bubble.SwallowError
    )

    local ErrorText = string.lower(tostring(Error))
    if StringFind(ErrorText, "blocked") or StringFind(ErrorText, "security") then
        Context.Report("Blocked function. [0x1]")
    end
end

--------------------------------------------------------------------------------
-- _b : gcinfo_hook_detection
--------------------------------------------------------------------------------
function Bubble.CheckGcinfoHook(Context)
    while true do
        if Context.Task.wait(10) then
            if Context.Gcinfo() ~= Context.Gcinfo() then
                Context.Report("nice gcinfo hook!")
            end
        else
            return
        end
    end
end

--------------------------------------------------------------------------------
-- Vb : global_env_probe        mb : spawn_global_env_probe
-- Nil out _G and shared, then see whether anything put them back.
--------------------------------------------------------------------------------
function Bubble.CheckGlobalEnvTamper(Context)
    while true do
        if Context.Task.wait(5) then
            _G = nil
            shared = nil
            if _G or shared then
                Context.Report("_G")
            end
        else
            return
        end
    end
end

function Bubble.SpawnGlobalEnvProbe(Context)
    Context.Task.spawn(function()
        Bubble.CheckGlobalEnvTamper(Context)
    end)
end

--------------------------------------------------------------------------------
-- jb : coroutine_tostring_check
-- __tostring that yields must raise "thread is not yieldable".
--------------------------------------------------------------------------------
function Bubble.CheckTostringMetamethod(Context)
    local Report = Context.Report
    local Target = {}

    setmetatable(Target, { __tostring = Bubble.WaitTostringProbe(Context.Task) })

    local Ok, Result = Context.SafeResume(function()
        return tostring(Target)
    end)

    if Ok then
        Report("Invalid metamethod behavior. [0x1]")
    end
    if Result ~= "thread is not yieldable" then
        Report("Invalid metamethod behavior. [0x2]")
    end
end

--------------------------------------------------------------------------------
-- Ua : generic_for_iterator  (main-loop alias: check_metamethod_mismatch)
-- 26-state dispatcher; the counted loop is 1..10 with a step of 1. Every opaque
-- predicate on the path is constant, so the graph reduces to this.
--------------------------------------------------------------------------------
-- PATCH 2 — Part 3A, REPLACE the whole function
function Bubble.CheckMetamethodMismatch(Context, ReferenceEnvironment)
    local Report = Context.Report
    for Level = 1, 10 do
        local Ok, Environment = Context.SafeResume(Context.Getfenv, Level)
        if Ok then
            if Environment ~= ReferenceEnvironment.Value then
                Report("Metamethod mismatch. [0x1]")
            end
            if Environment["getgenv"]
                or Environment["hookfunction"]
                or Environment["identifyexecutor"] then
                Report("Metamethod mismatch. [0x2]")
            end
        end
    end
end

--------------------------------------------------------------------------------
-- db : string_tamper_detection
-- 41-state dispatcher, no back edges — fully linear once the opaque predicates
-- are folded. Probe order and report order below are the original's.
--
-- The four flag cells are written by the message handlers and NEVER read
-- anywhere in the script. Dead writes, preserved.
--
-- ProtectedCall is xpcall at the only call site, so the second argument of each
-- pair is a MESSAGE HANDLER, not a success callback.
--------------------------------------------------------------------------------
function Bubble.StringTamperDetection(Context, TargetObject)
    local Report        = Context.Report
    local ProtectedCall = Context.ProtectedCall

    local HookFlag      = Cell(nil) -- dead
    local HttpGetFlag   = Cell(nil) -- dead
    local PaddedKeyFlag = Cell(nil) -- dead
    local NameFlag      = Cell(nil) -- dead

    local ParentOk, ParentError = ProtectedCall(
        function() return TargetObject["parent"] end,
        function()
            HookFlag.Value = true
            Report("Great hook bro")
        end
    )

    local HttpGetOk, HttpGetMethod = ProtectedCall(
        function() return TargetObject["HttpGet"] end,
        function() HttpGetFlag.Value = true end
    )

    local PaddedOk, PaddedHttpGet = ProtectedCall(
        function() return TargetObject["HttpGet\0\0\0\0"] end,
        function() PaddedKeyFlag.Value = "have" end
    )

    local NameOk, NameValue = ProtectedCall(
        function() return TargetObject["Name"] end,
        function() NameFlag.Value = true end
    )

    local TableKeyOk, TableKeyValue = ProtectedCall(
        function() return TargetObject[{}] end,
        Bubble.IgnoreProbeResult
    )

    if ParentOk ~= true      then Report("Noob") end
    if HttpGetOk ~= false    then Report("Skill issue") end
    if PaddedOk ~= false     then Report("I hate you vibecoder") end
    if NameOk ~= true        then Report("#detectdat") end
    if ParentError ~= nil    then Report("No.") end
    if HttpGetMethod ~= nil  then Report("What?") end
    if PaddedHttpGet ~= nil  then Report("WHAT???") end
    if Context.TypeOf(NameValue) ~= "string" then Report(NameValue) end
    if TableKeyOk ~= false   then Report("noob") end
    if TableKeyValue ~= nil  then Report("i hate noobs like u") end
end

--------------------------------------------------------------------------------
-- Wa : metamethod_hook_detection
-- 37-state dispatcher. The sentinel probes run ONCE, then the comparison loop
-- runs forever on a 5-second tick, spawning the gcinfo and timing checks.
--
-- The three reference cells (bundle slots 19, 6, 13) are filled by the main
-- loop's own sentinel probes: select(2, xpcall(game.____ = nil / read / call,
-- probe_caller_info)). They arrive as holders, so they are read fresh each tick.
--
-- Depends on Bubble.DebugTimingCheck, delivered in Part 3B.
--------------------------------------------------------------------------------
function Bubble.MetamethodHookDetection(Context, NewindexReference, IndexReference, NamecallReference)
    local Report = Context.Report
    local Warn   = Context.Warn
    local Game   = Context.Game

    local function ReadSentinel()
        return Game["____"]
    end

    local function CallSentinel()
        Game.____(Game) -- dot-call is the probe; colon form would not raise
    end

    local function ClearSentinel()
        Game["____"] = nil
    end

    local function ProbeCallerInfo()
        return Context.Debug.info(2, "f\0")
    end

    if Context.TypeOf(Context.GetMetatable(Game)) ~= "string" then
        Report("psa was so good that they didnt wanna env leak bro")
    end

    local ClearResult = Context.Select(2, ProtectedCallSentinel(Context, ClearSentinel, ProbeCallerInfo))
    local ReadResult  = Context.Select(2, ProtectedCallSentinel(Context, ReadSentinel,  ProbeCallerInfo))
    local CallResult  = Context.Select(2, ProtectedCallSentinel(Context, CallSentinel,  ProbeCallerInfo))

    while Context.Task.wait(5) do
        if NewindexReference.Value ~= ClearResult then
            Warn("__newindex hook dete\0cted")
            Report("Metamethod mismatch. [0x4]")
        end
        if IndexReference.Value ~= ReadResult then
            Warn("__index hook dete\0cted")
            Report("Metamethod mismatch. [0x5]")
        end
        if NamecallReference.Value ~= CallResult then
            Warn("__namecall hook dete\0cted")
            Report("Metamethod mismatch. [0x6]")
        end

        Context.Task.spawn(function() Bubble.CheckGcinfoHook(Context) end)
        Context.Task.spawn(function() Bubble.DebugTimingCheck(Context) end)
    end
end

-- Helper for the three identical select(2, xpcall(...)) chains above.
function ProtectedCallSentinel(Context, Sentinel, MessageHandler)
    return Context.ProtectedCall(Sentinel, MessageHandler)
end

--==============================================================================
-- PART 3B / 8 : Timing orchestrator & environment integrity
--==============================================================================

--------------------------------------------------------------------------------
-- One-line probe factories used by the checks below.
-- All of these are expected to RAISE; the error text is the measurement.
--------------------------------------------------------------------------------

-- Ib : write_fresh_table_key
function Bubble.WriteFreshTableKey(TargetObject)
    return function()
        TargetObject[{}] = 1
    end
end

-- Jb : invoke_with_game
-- Dot-form, three arguments: this is rawset(game, {}, 1), not a method call.
function Bubble.InvokeWithGame(RawSet)
    return function()
        local FreshKey = {}
        RawSet(game, FreshKey, 1)
    end
end

-- Hb : workspace_assign_bait
function Bubble.WorkspaceAssignBait(TargetObject, ReplacementValue)
    return function()
        TargetObject["Workspace"] = ReplacementValue
    end
end

-- Tb : call_http_get_method   (no URL argument — that is the probe)
function Bubble.CallHttpGetMethod(HttpReceiver)
    return function()
        return HttpReceiver.HttpGet(HttpReceiver)
    end
end

-- Ub : http_get_bait_url
function Bubble.HttpGetBaitUrl(HttpReceiver)
    return function()
        return HttpReceiver.HttpGet(HttpReceiver, "v1_coming_soon_trust me")
    end
end

-- Va : call_marker_method_5   (five underscores, dot-call — keep both)
function Bubble.CallMarkerMethod5(TargetObject)
    return function()
        return TargetObject._____(TargetObject)
    end
end

-- Db : http_request_internal
function Bubble.HttpRequestInternal(Sink, Game)
    return function()
        local HttpService = Game.GetService(Game, "HttpService")
        Sink(HttpService, "RequestInternal", Game, {})
    end
end

--------------------------------------------------------------------------------
-- fb : workspace_property_check
-- Also inlined verbatim as check_metamethod_bait_results inside debug_timing_check.
--
-- Three assignment probes. Each must fail, AND the error text must still carry
-- the script's own path — a rewritten error message is the detection.
-- The 921 <= 216 branch is constant-false; both arms do the same check.
--------------------------------------------------------------------------------
function Bubble.CheckWorkspacePropertyIntegrity(Context)
    local Report     = Context.Report
    local SafeResume = Context.SafeResume
    local Game       = Context.Game

    local NewindexOk, NewindexError = SafeResume(Bubble.WriteFreshTableKey(Game))
    local RawSetOk,   RawSetError   = SafeResume(Bubble.InvokeWithGame(Context.RawSet))
    local ReadOnlyOk, ReadOnlyError = SafeResume(
        Bubble.WorkspaceAssignBait(Game, Context.Workspace))

    if NewindexOk ~= false then
        Report(918)
    end
    if not StringFind(tostring(NewindexError), "ReplicatedFirst.Main.BubbleChat") then
        Report(919)
    end

    if RawSetOk ~= false then
        Report(920)
    end
    if not StringFind(tostring(RawSetError), "ReplicatedFirst.Main.BubbleChat") then
        Report(921)
    end
    if ReadOnlyOk ~= false then
        Report(923)
    end

    if not StringFind(tostring(ReadOnlyError),
        "Unable to assign property Workspace. Property is read only") then
        Report(924)
    end
end

--------------------------------------------------------------------------------
-- lb : http_get_consistency_check
-- Also inlined as check_httpget_larp inside debug_timing_check.
--
-- NOTE: the standalone member receives HttpService; the inlined copy receives
-- `game` (bundle cell 13). The receiver is a parameter for that reason.
--
-- Both calls are expected to fail. A success, or two different return values,
-- means HttpGet is being intercepted.
--------------------------------------------------------------------------------
function Bubble.CheckHttpGetConsistency(Context, HttpReceiver)
    local Report     = Context.Report
    local SafeResume = Context.SafeResume

    local NoArgOk, NoArgResult = SafeResume(Bubble.CallHttpGetMethod(HttpReceiver))
    local BaitOk,  BaitResult  = SafeResume(Bubble.HttpGetBaitUrl(HttpReceiver))

    if NoArgOk then
        Report("No larping!")
    end
    if BaitOk then
        Report("Nice larp.")
    end
    if NoArgResult ~= BaitResult then
        Report("LARP")
    end
end

--------------------------------------------------------------------------------
-- The 18-slot standard-library bundle.
-- Slot order and assignment order are the original's (states 55 then 50).
-- Every entry is called with NO arguments by the timing loop.
--------------------------------------------------------------------------------
function Bubble.BuildStandardLibraryProbeBundle(Context)
    local DebugLib  = Context.Debug
    local Coroutine = Context.Coroutine
    local Os        = os
    local Bundle    = {}

    Bundle[3]  = DebugLib.info
    Bundle[5]  = Coroutine.create
    Bundle[10] = Context.Getfenv
    Bundle[7]  = Coroutine.running
    Bundle[2]  = warn
    Bundle[4]  = DebugLib.traceback
    Bundle[1]  = print
    Bundle[12] = Os.time
    Bundle[15] = pairs
    Bundle[13] = Os.clock
    Bundle[14] = Os.date
    Bundle[8]  = Coroutine.resume
    Bundle[11] = Context.Gcinfo
    Bundle[9]  = Coroutine.yield
    Bundle[6]  = Coroutine.wrap
    Bundle[16] = ipairs
    Bundle[17] = typeof
    Bundle[18] = type

    return Bundle
end

--------------------------------------------------------------------------------
-- cb : debug_timing_check
-- 35-state dispatcher. Reachable graph:
--   1 -> 157 -> 37 -> 55 -> 50 -> 119 -> 224 -> 73 -> 130 -> 48
--   48 -> 20 -> 253 -> 77 -> 64 -> 131 -> 231 -> 21 -> 103
--   103 -> 254 -> 123 -> 61 -> 193 -> 178 -> 143 -> 154 -> 158 -> 20 (loop)
--   103 -> 61 -> 153 -> 178 -> 158 -> 20 (loop, no report)
--   48/158 -> 167 (return)
-- Unreachable: 62, 71, 102, 122, 200, 217, 223.
--
-- The whole thing reduces to: spawn the bait batch, then call every stdlib
-- function bare and look for "C stack overflow" — the signature of a recursive
-- hook proxy.
--------------------------------------------------------------------------------
function Bubble.DebugTimingCheck(Context)
    local Report = Context.Report
    local Bundle = Bubble.BuildStandardLibraryProbeBundle(Context)

    --------------------------------------------------------------------------
    -- Nested detection bodies. In the supplied dump these ten are constructed
    -- (states 119 / 224 / 73) and NEVER invoked. Each is byte-identical to the
    -- standalone member named in its comment, so they are reconstructed as
    -- forwarders rather than duplicated. Kept, not deleted.
    --------------------------------------------------------------------------
    local function SetupRawAccessHooks()            -- hb
        return Bubble.SetupRawAccessHooks(Context)
    end

    local function CheckMetamethodBaitResults()     -- fb
        return Bubble.CheckWorkspacePropertyIntegrity(Context)
    end

    local function CheckGlobalFunctionHooks()       -- kb
        return Bubble.CheckGlobalFunctionEnvironment(Context)
    end

    local function SpawnGlobalEnvCheck()            -- mb
        return Bubble.SpawnGlobalEnvProbe(Context)
    end

    local function CheckDebugInfoConsistency()      -- gb
        return Bubble.CheckRobloxGlobalEnvironment(Context)
    end

    local function ProtectedCallBlockedCheck(TargetTable, MethodName, ...) -- ib
        return Bubble.CheckBlockedFunctionCall(Context, TargetTable, MethodName, ...)
    end

    local function CheckHttpGetLarp()               -- lb, receiver = game
        return Bubble.CheckHttpGetConsistency(Context, Context.Game)
    end

    local function CheckNewindexHookfunction()      -- nb
        return Bubble.CheckNewindexHookfunction(Context)
    end

    local function CheckTostringMetamethod()        -- jb
        return Bubble.CheckTostringMetamethod(Context)
    end

    local function StringTamperDetection()          -- db, target = game
        return Bubble.StringTamperDetection(Context, Context.Game)
    end

    --------------------------------------------------------------------------
    -- protected_spawn_http_baits -> spawn_http_bait_calls
    -- This is the ONLY nested closure the dispatcher actually runs.
    --
    -- The eight sinks are captured bundle cells. Their stdlib identities are
    -- not recoverable from the dump (the same locals are reassigned to the
    -- detection holders above before this runs), so they are named by the bait
    -- each one carries. Bait strings are verbatim.
    --------------------------------------------------------------------------
    local function SpawnHttpBaitCalls(Sinks)
        local Task = Context.Task

        Task.spawn(Bubble.HttpRequestInternal(Sinks.RequestInternal, Context.Game))
        Task.spawn(function() Sinks.Test("Test") end)
        Task.spawn(function() Sinks.TsundereFemboy("TsundereFemboy") end)
        Task.spawn(function() Sinks.Tsundere("Tsundere") end)
        Task.spawn(function() Sinks.SouthPark("DoYouKnowHowToStartAFireSouthPark") end)
        -- 133 <= 104 is constant-false: the "No" and "Jews" baits always fire.
        Task.spawn(function() Sinks.No("No") end)
        Task.spawn(function() Sinks.Offensive("Jews") end)
        Task.spawn(function() Sinks.SouthLarp("ImGoingDownToSouthLarp") end)
    end

    local function ProtectedSpawnHttpBaits(Sinks)
        -- Original: `local _, _ = SafeResume(...)`, a duplicate binding.
        local _ = Context.SafeResume(function()
            return SpawnHttpBaitCalls(Sinks)
        end)
    end

    Context.Task.spawn(function()
        return ProtectedSpawnHttpBaits(Context.BaitSinks)
    end)

    --------------------------------------------------------------------------
    -- The timing loop.
    -- Error is passed to string.find RAW (no tostring) exactly as the original
    -- does; a non-string error will raise here. Preserved.
    --------------------------------------------------------------------------
    for _, TargetFunction in Bubble.GenericIterator(Bundle, nil, nil) do
        local Ok, Error = Context.SafeResume(TargetFunction)
        if not Ok and StringFind(Error, "C stack overflow") then
            Report("Function Hook. [0x1]")
        end
    end
end

--------------------------------------------------------------------------------
-- z : environment_integrity_check
-- This is the standalone form of the main loop's run_metamethod_mismatch_check.
-- The `while true do ... if 80 < 104 then break end end` wrapper is a one-shot.
--------------------------------------------------------------------------------
function Bubble.EnvironmentIntegrityCheck(Context, NameList, EncodeName,
                                          NewindexReference, IndexReference,
                                          NamecallReference)
    TableInsert(NameList, EncodeName("AntiPookie"))

    local ReferenceEnvironment = Cell(Context.Getfenv())

    Context.ProtectedCall(
        Bubble.CallMarkerMethod5(Context.Game),
        function()
            return Bubble.CheckMetamethodMismatch(Context, ReferenceEnvironment)
        end
    )

    Context.Task.spawn(function()
        return Bubble.MetamethodHookDetection(
            Context, NewindexReference, IndexReference, NamecallReference)
    end)
end

--==============================================================================
-- PART 4 / 8 : World integrity + shared accessors
--==============================================================================

--------------------------------------------------------------------------------
-- Shared accessors and flag writers.
-- Each was a separate env member; bodies were identical where noted.
--------------------------------------------------------------------------------

function Bubble.GetCanCollide(Part)          -- Pa
    return function() return Part["CanCollide"] end
end

function Bubble.CanCollideTouchBait(Part)    -- Qa
    return function() Part["CanCollide"] = Part["CanCollide"] end
end

function Bubble.GetNameProperty(Target)      -- ob
    return function() return Target["Name"] end
end

function Bubble.GetParentProperty(Target)    -- pb : lowercase "parent" is the probe
    return function() return Target["parent"] end
end

function Bubble.GetFullName(Target)          -- qa
    return function() return Target:GetFullName() end
end

function Bubble.GetMarkerField(Target)       -- Xa and Q, identical bodies
    return function() return Target["____"] end
end

function Bubble.ClearMarkerField(Target)     -- Ya and r, identical bodies
    return function() Target["____"] = nil end
end

function Bubble.CallMarkerMethod(Target)     -- ab and L, identical bodies
    return function() Target.____(Target) end
end

function Bubble.SetFlagTrue(TargetCell)      -- ub, sc, wb: three identical members
    return function() TargetCell.Value = true end
end

function Bubble.SetHaveMarker(TargetCell)    -- vb
    return function() TargetCell.Value = "have" end
end

function Bubble.ConsumeFlag(TargetCell)      -- rc : writes false, returns false
    return function()
        TargetCell.Value = false
        return TargetCell.Value
    end
end

function Bubble.SetKeyedFlag(Cache, Key)     -- N
    if Key then
        Cache[Key] = true
    end
end

function Bubble.IndexFreshTableKey(Target)   -- tb
    return function() return Target[{}] end
end

function Bubble.InvokeIndexedNoArgs(Target, Key) -- Jc
    return function() Target[Key]() end
end

function Bubble.CallPrint(Sink)              -- C
    return function() Sink() end
end

function Bubble.CallWithArg(Fn)              -- Y
    return function(Argument) Fn(Argument) end
end

function Bubble.SetNameFromCallback(Target, NameSource) -- Mc
    return function() Target["Name"] = NameSource() end
end

function Bubble.LookupUppercasedKey(Target, Key) -- Kc
    return function() return Target[string.upper(tostring(Key))] end
end

function Bubble.Wait3(TaskLib)               -- T
    return function() TaskLib.wait(3) end
end

function Bubble.Wait10Clear(TaskLib, TargetCell) -- B
    return function()
        TaskLib.wait(10)
        TargetCell.Value = nil
    end
end

function Bubble.Wait5Loop(TaskLib, FlagCell)  -- U : reads the flag, discards it
    return function()
        while TaskLib.wait(5) do
            local _ = FlagCell.Value
        end
    end
end

function Bubble.BlacklistedMethodCheck(Predicate, Report, Target) -- Ca
    return function()
        if not Predicate(Target) then
            Report("Blacklisted method. [0x1]")
        end
    end
end

--------------------------------------------------------------------------------
-- Da : xray_detection
-- Terrain.Changed hands us the property name; a LocalTransparencyModifier write
-- is the xray signature.
--------------------------------------------------------------------------------
function Bubble.XrayDetection(Context, PropertyName)
    if PropertyName:find("LocalTransparencyModifier") then
        Context.Report("Nice xray.")
    end
end

--------------------------------------------------------------------------------
-- u : terrain_change_monitor
-- The `while true ... if 95 <= 237 then break end` wrapper is a one-shot.
--------------------------------------------------------------------------------
function Bubble.TerrainChangeMonitor(Context)
    local Ok, Error = Context.SafeResume(function()
        return Bubble.ValidateSignalMember(Context, Context.Workspace, "Changed", "RBXScriptSignal")
    end)
    if not Ok then
        if Error then
            Context.Report(Error)
        else
            Context.Report("Unknown.")
        end
    end

    local Terrain = Context.Workspace:WaitForChild("Terrain")
    Terrain["Changed"]:Connect(function(PropertyName)
        return Bubble.XrayDetection(Context, PropertyName)
    end)
end

--------------------------------------------------------------------------------
-- K : gravity_monitor  (main-loop alias: check_gravity_tamper)
-- 30-state dispatcher, fully reducible.
--
-- Threshold reads are deliberately twice: `200 < gravity` then `gravity < 190`.
-- A hooked __index returning different values per read is caught by the gap.
-- Lowercase "gravity" is a real legacy Workspace alias — do not capitalise it.
--------------------------------------------------------------------------------
function Bubble.MonitorGravity(Context)
    local Report    = Context.Report
    local Workspace = Context.Workspace

    local function Validate(PropertyName, ExpectedType)
        local Ok, Error = Context.SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Workspace, PropertyName, ExpectedType)
        end)
        if not Ok then
            if Error then
                Report(Error)
            else
                Report("Unknown.")
            end
        end
    end

    Validate("Gravity", "number")
    Validate("Changed", "RBXScriptSignal")

    TableInsert(Context.NameList, Context.EncodeName("SkibidiTamper"))

    while Context.Task.wait() do
        if 200 < Workspace["gravity"] then
            Report("Unauthorized action. [0x8]")
        elseif Workspace["gravity"] < 190 then
            Report("Unauthorized action. [0x8]")
        end
    end
end

--------------------------------------------------------------------------------
-- Na : humanoid_rootpart_check
-- Also inlined as check_humanoid_health_noclip inside noclip_detection.
--
-- Every branch re-reads Workspace[Player.Name] rather than caching it. Preserved.
-- The original's four `if v807 then Report(...) end` arms sit on a falsy v807 and
-- are provably dead; dropped.
--
-- The else arm indexes Workspace[Player.Name]["Humanoid"] with no nil guard, so
-- it RAISES when the character is absent. That is the original behaviour.
--------------------------------------------------------------------------------
function Bubble.CheckHumanoidRootPart(Context)
    local Report    = Context.Report
    local Workspace = Context.Workspace
    local Player    = Context.Player

    if Workspace[Player["Name"]] then
        if Workspace[Player["Name"]]["HumanoidRootPart"] then
            if Workspace[Player["Name"]]["Humanoid"] then
                if 0 < Workspace[Player["Name"]]["Humanoid"]["Health"] then
                    Report("DONT LIE TO ME.")
                end
            end
        end
    else
        if Workspace[Player["Name"]]["Humanoid"] then
            if 0 < Workspace[Player["Name"]]["Humanoid"]["Health"] then
                Report("DONT LIE TO ME.")
            end
        end
    end
end

--------------------------------------------------------------------------------
-- y : noclip_detection
-- 72-state dispatcher. Reachable shape:
--   41 -> 17 -> 134 -> 89 -> 82 -> 55
--   55 -> 196 (character present) | 36 (return)
--   196 -> 166 (children sweep) | 168 (character absent)
--   168 -> 149 -> 103 -> 147 -> 156 -> 82
--   166 -> 28 -> 37 -> 157 -> 252 -> 12 -> 93 -> 250
--   250 -> 127 (Head BasePart) | 139 (next child)
--   127 -> 9 -> 119 -> ... -> 65 -> 64 -> 150 -> ... -> 181 -> 57 -> 58
--        -> 245 -> ... -> 246 -> 80 -> 107 -> 255 -> 139
--   139 -> 37 | 231 (sweep done)
--   231 -> 88 -> 83 -> 77 -> 244 -> 47 -> 66 -> 71 -> 162 -> 0 -> 148
--   148 -> 81 -> 133 -> 209 | 209
--   209 -> 124 -> 59 -> 82
--------------------------------------------------------------------------------
function Bubble.NoclipDetection(Context)
    local Report     = Context.Report
    local SafeResume = Context.SafeResume
    local Player     = Context.Player
    local InstanceLib = Context.Instance

    TableInsert(Context.NameList, Context.EncodeName("NoclipDtc"))

    -- Written on every sweep, never read anywhere in the script. Dead accumulator.
    local TrackedParts = {}

    local function Validate(Target, PropertyName, ExpectedType)
        local Ok, Error = SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Target, PropertyName, ExpectedType)
        end)
        if not Ok then
            if Error then
                Report(Error)
            else
                Report("Unknown.")
            end
        end
    end

    while Context.Task.wait(5) do
        if Player["Character"] ~= nil then
            ------------------------------------------------------------------
            -- Character sweep.
            ------------------------------------------------------------------
            for _, Child in Bubble.GenericIterator(Player["Character"]:GetChildren()) do
                TableInsert(TrackedParts, Child)

                if Child:IsA("BasePart") and Child["Name"] == "Head" then
                    Validate(Child, "CanCollide", "boolean")
                    Validate(Child, "ClassName", "string")
                    Validate(Child, "Name", "string")

                    SafeResume(Bubble.CanCollideTouchBait(Child))

                    if Child["canCollide"] ~= Child["CanCollide"] then
                        Report("Mismatch [0xN]")
                    end
                    if Child["CanCollide"] ~= true then
                        Report("Unauthorized action [0x1]")
                    end
                end
            end

            ------------------------------------------------------------------
            -- Decoy part + impossible-property probe.
            ------------------------------------------------------------------
            local DecoyPart     = InstanceLib.new("Part", Player["Character"])
            local DecoyHumanoid = InstanceLib.new("Humanoid") -- no parent, intentional

            DecoyPart["CanCollide"] = true
            DecoyPart["Size"]       = Vector3.new(0, 0, 0)
            DecoyPart["Name"]       = "Balls"

            -- Humanoid has no CanCollide. This MUST fail; success means a hook.
            local ReadOk = SafeResume(Bubble.GetCanCollide(DecoyHumanoid))

            if not DecoyPart["CanCollide"] then
                Report("Nice noclip bypass! [0x999]")
            end
            if ReadOk then
                Report("Nice noclip bypass! [0x998]")
            end

            DecoyPart:Destroy()
            DecoyHumanoid:Destroy()
        else
            ------------------------------------------------------------------
            -- Character absent: lowercase "character" must also be absent.
            ------------------------------------------------------------------
            if Player["character"] ~= nil then
                Report("STOP LYING TO ME.")
            end
            SafeResume(function()
                return Bubble.CheckHumanoidRootPart(Context)
            end)
        end
    end
end

--------------------------------------------------------------------------------
-- ra : saveinstance_detection_1
-- The inner guard is `252 <= 182` — constant false. The part flood never exits.
--------------------------------------------------------------------------------
function Bubble.SaveInstanceDetection1(Context, AddedInstance)
    while true do
        if AddedInstance["ClassName"] == "UGCValidationService" then
            Context.Report("Detected - Saveinstance [0x1].")
            while true do
                Context.Instance.new("Part", Context.Workspace)
            end
        else
            return
        end
    end
end

--------------------------------------------------------------------------------
-- sa : saveinstance_detection_1b
-- Same payload, no outer re-check loop.
--------------------------------------------------------------------------------
function Bubble.SaveInstanceDetection1b(Context, AddedInstance)
    if AddedInstance["ClassName"] == "UGCValidationService" then
        Context.Report("Detected - Saveinstance [0x1].")
        while true do
            Context.Instance.new("Part", Context.Workspace)
        end
    end
end

--------------------------------------------------------------------------------
-- s : saveinstance_detection_2
-- 30-state dispatcher.
--   60 -> 253 -> 221 -> 128 -> 131 -> 139 -> 178/7 -> 7 -> 58 -> 63
--   63 -> 192 (not Studio) | 64 (return)
--   192 -> 105 -> 227 -> 201
--   201 -> 41 (tick) | 64 (return)
--   41 -> 81 -> 156 -> 222 | 222
--   222 -> 159 -> 242 -> 30
--   30 -> 42 (service found) | 227 (wait again)
--   42 -> 251 -> 130 <-> 71  (part flood, no exit)
--
-- Note the callback swap: variant 1b on the first connection, variant 1 after.
-- `v917 = nil` at state 222 is a dead store — overwritten at 159.
--------------------------------------------------------------------------------
function Bubble.SaveInstanceDetection2(Context)
    local Report      = Context.Report
    local Game        = Context.Game
    local InstanceLib = Context.Instance

    TableInsert(Context.NameList, Context.EncodeName("IsraelTheme"))

    local Ok, Error = Context.SafeResume(function()
        return Bubble.ValidateSignalMember(Context, Game, "ServiceAdded", "RBXScriptSignal")
    end)
    if not Ok then
        if Error then
            Report(Error)
        else
            Report("Unknown.")
        end
    end

    if Context.RunService:IsStudio() then
        return
    end

    local Connection = Game.ServiceAdded:Connect(function(AddedInstance)
        return Bubble.SaveInstanceDetection1b(Context, AddedInstance)
    end)

    while Context.Task.wait(5) do
        if Connection then
            Connection:Disconnect()
        end

        Connection = Game.ServiceAdded:Connect(function(AddedInstance)
            return Bubble.SaveInstanceDetection1(Context, AddedInstance)
        end)

        if Game:FindService("UGCValidationService") then
            Report("Detected - Saveinstance [0x2].")
            while true do
                InstanceLib.new("Part", Context.Workspace)
            end
        end
    end
end

--------------------------------------------------------------------------------
-- Yb : teleport_tool_iy_detection
-- The inner `while true` always breaks after one pass (45 < 16 is false), so it
-- reduces to a single check per tick.
--------------------------------------------------------------------------------
function Bubble.TeleportToolIyDetection(Context)
    local Player = Context.Player
    local Game   = Context.Game

    while Context.Task.wait(1) do
        local ToolInGame = Game:FindFirstChild("Teleport Tool", true)

        local Character = Player["Character"]
        if not Character then
            Character = Player.CharacterAdded:Wait()
        end

        local ToolInBackpack  = Player["Backpack"]:FindFirstChild("Teleport Tool", true)
        local ToolInCharacter = Character:FindFirstChild("Teleport Tool", true)

        if ToolInGame ~= nil or ToolInCharacter ~= nil or ToolInBackpack ~= nil then
            Context.Report("Skill issue. You are using IY")
        end
    end
end

--------------------------------------------------------------------------------
-- A : teleport_tool_check_runner
-- Runs the detection under SafeResume (coroutine create+resume), NOT task.spawn.
--------------------------------------------------------------------------------
function Bubble.TeleportToolCheckRunner(Context)
    TableInsert(Context.NameList, Context.EncodeName("Grandma cookies"))
    Context.SafeResume(function()
        return Bubble.TeleportToolIyDetection(Context)
    end)
end

--------------------------------------------------------------------------------
-- D : vehicle_ancestor_check  (main-loop alias: is_vehicle_descendant)
-- Memoised ancestry test. The `165 <= 4` guard is constant false; the nested
-- `if v1320 then if v1320 then` duplicates collapse to one test.
--------------------------------------------------------------------------------
function Bubble.IsVehicleDescendant(VehicleCache, Target)
    if VehicleCache[Target] then
        return true
    end
    if VehicleCache[Target["Parent"]] then
        return true
    end
    if Target:FindFirstAncestor("Jeep") then
        return true
    end

    local Parent = Target["Parent"]
    if Parent then
        return Parent["Name"] == "Chassis"
    end
    return false
end

--------------------------------------------------------------------------------
-- W : rbxsignal_hook_check
-- The flag is set by the DescendantAdded handler (Part 7). If no descendant has
-- ever fired, the signal was intercepted.
--------------------------------------------------------------------------------
function Bubble.RbxSignalHookCheck(Context, DescendantSeenFlag)
    if not DescendantSeenFlag.Value then
        Context.Report("RBXScriptSignal hook. [0x192]")
    end
end

--==============================================================================
-- PART 5 / 8 : Remotes, HTTP & bait calls
--==============================================================================

--------------------------------------------------------------------------------
-- Remote calling-convention probes.
-- Every one of these is expected to RAISE. The cross-type self arguments are
-- deliberate and must not be resugared into colon form.
--------------------------------------------------------------------------------

-- Ma : boot_handshake_fire
function Bubble.BootHandshakeFire(ReplicatedStorage, Argument)
    return function()
        local BootRemote = ReplicatedStorage:WaitForChild("boot")
        BootRemote:FireServer(Argument)
    end
end

-- La : remote_invoke_test
-- InvokeServer is read off `Target` but called with a NEW RemoteEvent as self.
function Bubble.RemoteInvokeTest(Target, InstanceLib)
    return function()
        local InvokeServer = Target["InvokeServer"]
        InvokeServer(InstanceLib.new("RemoteEvent"), "TEST")
    end
end

-- Ka : remotefunction_fire_test
-- FireServer is read off `Target` but called with a NEW RemoteFunction as self.
function Bubble.RemoteFunctionFireTest(Target, InstanceLib)
    return function()
        local FireServer = Target["FireServer"]
        FireServer(InstanceLib.new("RemoteFunction"), "test")
    end
end

-- Ja : fire_server_case_bait
function Bubble.FireServerCaseBait(Target)
    return function()
        Target.FireSERVER(Target, nil)
    end
end

-- Ia : fire_server_lower_bait
function Bubble.FireServerLowerBait(Target)
    return function()
        Target["fireserver"](Target)
    end
end

-- Ic : connect_bait_test
-- Dot-form Connect with a string: must raise "invalid argument #1 to 'Connect'".
function Bubble.ConnectBaitTest(Target, MemberName)
    return function()
        Target[MemberName]["Connect"]("Test")
    end
end

--------------------------------------------------------------------------------
-- HTTP accessors.
--------------------------------------------------------------------------------

-- sb : get_http_get_method
function Bubble.GetHttpGetMethod(HttpReceiver)
    return function()
        return HttpReceiver["HttpGet"]
    end
end

-- rb : get_http_get_padded
-- Four trailing NULs. A hook that string-matches "HttpGet" misses this lookup.
function Bubble.GetHttpGetPadded(HttpReceiver)
    return function()
        return HttpReceiver["HttpGet\0\0\0\0"]
    end
end

--------------------------------------------------------------------------------
-- Bait call family.
-- Each is a separate env member with its own captured sink. The strings are
-- tripwires for executor loggers / string filters, preserved byte-for-byte.
--------------------------------------------------------------------------------

function Bubble.BaitCallTest(Sink)              -- Eb
    return function() Sink("Test") end
end

function Bubble.BaitCallTsundereFemboy(Sink)    -- Fb
    return function() Sink("TsundereFemboy") end
end

function Bubble.BaitCallTsundere(Sink)          -- Bb
    return function() Sink("Tsundere") end
end

function Bubble.BaitCallSouthPark(Sink)         -- Gb
    return function() Sink("DoYouKnowHowToStartAFireSouthPark") end
end

function Bubble.BaitCallSouthLarp(Sink)         -- Ab
    return function() Sink("ImGoingDownToSouthLarp") end
end

function Bubble.BaitCallNo(Sink)                -- Cb
    return function() Sink("No") end
end

function Bubble.BaitCallOffensive(Sink)         -- zb
    return function() Sink("Jews") end
end

function Bubble.BaitCallLarp1(Sink)             -- v
    return function() Sink("larp #1") end
end

function Bubble.BaitCallUndetected(Sink)        -- Hc
    return function() Sink("Hello why is my anticheat undetected? [0x67]") end
end

function Bubble.BaitCallDestroy(Sink)           -- Gc
    return function() Sink("no destroy pls.. [-0x38F1A4]") end
end

-- qb : bait_call_great_hook
-- This is the ONLY reader of holder slots [2] and [3] in the whole script.
-- [2] is the holder itself and [3] is the constant 1, so the two lines resolve
-- to Holder[1] = true. That is the proof the Cell decoration is inert.
function Bubble.BaitCallGreatHook(FlagCell, Report)
    return function()
        FlagCell.Value = true
        Report("Great hook bro")
    end
end

--------------------------------------------------------------------------------
-- yb : spawn_bait_calls
-- Bundle map fully resolved (see table above). Sinks is a named record instead
-- of ten positional cells.
--
-- The `133 <= 104` guard is constant false, so the No / Jews / SouthLarp baits
-- always fire. The SouthLarp-only branch is unreachable.
--------------------------------------------------------------------------------
function Bubble.SpawnBaitCalls(Context, Sinks)
    local Spawn = Context.Task.spawn

    Spawn(Bubble.HttpRequestInternal(Sinks.RequestInternal, Context.Game))
    Spawn(Bubble.BaitCallTest(Sinks.Test))
    Spawn(Bubble.BaitCallTsundereFemboy(Sinks.TsundereFemboy))
    Spawn(Bubble.BaitCallTsundere(Sinks.Tsundere))
    Spawn(Bubble.BaitCallSouthPark(Sinks.SouthPark))
    Spawn(Bubble.BaitCallNo(Sinks.No))
    Spawn(Bubble.BaitCallOffensive(Sinks.Offensive))
    Spawn(Bubble.BaitCallSouthLarp(Sinks.SouthLarp))
end

--------------------------------------------------------------------------------
-- eb : run_bait_spawner
-- Runs under SafeResume (coroutine create + resume), NOT task.spawn.
-- Original: `local _, _ = SafeResume(...)`, a duplicate binding.
--------------------------------------------------------------------------------
function Bubble.RunBaitSpawner(Context, Sinks)
    local _ = Context.SafeResume(function()
        return Bubble.SpawnBaitCalls(Context, Sinks)
    end)
end

--------------------------------------------------------------------------------
-- w : remote_metatable_bait
-- 37-state dispatcher. Reachable shape:
--   90 -> 154 -> 8 -> 242 -> 41 -> 27 -> 168 -> 213 -> 141 -> 202 -> 159 -> 110
--   110 -> 177 (tick) | 140 (return)
--   177 -> 81 -> 12 -> 68 -> 253 -> 38 -> 232 -> 9 -> 113 -> 30
--   30 -> 31 -> 249 -> 65 | 65
--   65 -> 221 -> 84 -> 206 | 206
--   206 -> 254 -> 46 -> 85 | 85
--   85 -> 145 -> 157 -> 2 | 2
--   2 -> 116 -> 91 -> 159 (loop)
--
-- The metatable is built ONCE, outside the loop. So is the bait table.
--------------------------------------------------------------------------------
function Bubble.RemoteMetatableBait(Context)
    local Report      = Context.Report
    local SafeResume  = Context.SafeResume
    local InstanceLib = Context.Instance

    TableInsert(Context.NameList, Context.EncodeName("Im finished"))

    Context.Task.spawn(Bubble.BootHandshakeFire(Context.ReplicatedStorage, Context.NameList))

    --------------------------------------------------------------------------
    -- The bait table. Every metamethod resolves to Report, so any access at all
    -- from a serializer / spy / logger fires a kick naming the touched key.
    -- Assignment order below is the original's (states 27, 168, 213, 141).
    --------------------------------------------------------------------------
    local BaitTable = { bait = 67 }
    local BaitMetatable = {}

    BaitMetatable["__index"]    = Report
    BaitMetatable["__newindex"] = Report
    BaitMetatable["__call"]     = Report
    BaitMetatable["__concat"]   = Report
    BaitMetatable["__unm"]      = Report
    BaitMetatable["__add"]      = Report
    BaitMetatable["__sub"]      = Report
    BaitMetatable["__mul"]      = Report
    BaitMetatable["__div"]      = Report
    BaitMetatable["__idiv"]     = Report
    BaitMetatable["__mod"]      = Report
    BaitMetatable["__pow"]      = Report
    BaitMetatable["__tostring"] = Report
    BaitMetatable["__eq"]       = Report
    BaitMetatable["__lt"]       = Report
    BaitMetatable["__le"]       = Report
    BaitMetatable["__len"]      = Report
    BaitMetatable["__iter"]     = Report

    setmetatable(BaitTable, BaitMetatable)

    -- Incremented every tick, never read. Dead counter, preserved.
    local TickCount = 0

    while Context.Task.wait(10) do
        TickCount = TickCount + 1

        local RemoteEvent    = InstanceLib.new("RemoteEvent")
        local RemoteFunction = InstanceLib.new("RemoteFunction") -- never destroyed

        ----------------------------------------------------------------------
        -- Four convention probes. Note the cross-type self arguments.
        ----------------------------------------------------------------------
        local InvokeOk = SafeResume(function()
            local InvokeServer = RemoteFunction["InvokeServer"]
            InvokeServer(InstanceLib.new("RemoteEvent"), "TEST")
        end)

        local MixedCaseOk = SafeResume(function()
            RemoteEvent.FireSERVER(RemoteEvent, nil)
        end)

        local LowerCaseOk = SafeResume(function()
            RemoteEvent["fireserver"](RemoteEvent)
        end)

        local FireOnFunctionOk = SafeResume(function()
            local FireServer = RemoteEvent["FireServer"]
            FireServer(InstanceLib.new("RemoteFunction"), "test")
        end)

        ----------------------------------------------------------------------
        -- Report order is the dispatcher's: mixed case, lowercase, fire-on-
        -- function, then invoke. Do not reorder.
        ----------------------------------------------------------------------
        if MixedCaseOk then
            Report("i love :lower()")
        end
        if LowerCaseOk then
            Report("imagine :lower() in the big 26")
        end
        if FireOnFunctionOk then
            Report("nice remotespy LOL")
        end
        if InvokeOk then
            Report("noob")
        end

        RemoteEvent:FireServer(BaitTable, true)
        RemoteEvent:Destroy()
    end
end

--==============================================================================
-- PART 6 / 8 : GUI & input
--==============================================================================

--------------------------------------------------------------------------------
-- pc : dev_console_visible_check
-- Run under SafeResume, which is coroutine.create + resume — synchronous, so the
-- flag is populated before the caller reads it.
--------------------------------------------------------------------------------
function Bubble.CheckDevConsoleVisible(StarterGui, DevConsoleVisibleFlag)
    return function()
        DevConsoleVisibleFlag.Value = StarterGui:GetCore("DevConsoleVisible")
    end
end

--------------------------------------------------------------------------------
-- qc : clicked_object_check
-- Deferred 0.05s after a hit. If the button's own MouseButton1Down handler did
-- not fire in that window, something else swallowed the click.
--
-- The `while true ... if 128 <= 0` wrapper is a one-shot.
-- `1 <= MissCount` is always true after the increment: the else arm is dead.
--------------------------------------------------------------------------------
function Bubble.CheckClickedObject(Context, PendingClickFlag, MissCount, GuiEntry)
    Context.Task.wait(0.05)

    local WasClicked = GuiEntry["Clicked"]()

    if not WasClicked then
        MissCount.Value = MissCount.Value + 1
        if 1 <= MissCount.Value then
            Context.Report("Unidentified object. [0x1]")
        else
            PendingClickFlag.Value = false -- unreachable, preserved
        end
    else
        MissCount.Value = 0
        PendingClickFlag.Value = false
    end
end

--------------------------------------------------------------------------------
-- R : larp_enable_toggle   (main-loop alias: report_larp_2_3)
-- "Disabled" is not a real GuiObject member. The read is the probe.
-- The `149 <= 105` guard is constant false; both arms do the same second check.
--------------------------------------------------------------------------------
function Bubble.LarpEnableToggle(Context, GuiObject)
    if not GuiObject["Enabled"] then
        Context.Report("larp #2")
    end
    if GuiObject["Disabled"] then
        Context.Report("larp #3")
    end
end

--------------------------------------------------------------------------------
-- kc : gui_bounds_check
-- 12 duplicated arms folded. Short-circuit order and read counts preserved:
-- mouse Y is read once up front, mouse X twice, and the Y comparisons only run
-- if both X comparisons passed.
--------------------------------------------------------------------------------
function Bubble.GuiBoundsCheck(GuiService, GuiObject, MousePosition)
    local AbsoluteSize     = GuiObject["AbsoluteSize"]
    local AbsolutePosition = GuiObject["AbsolutePosition"]
    local Inset            = GuiService:GetGuiInset() -- second return discarded
    local AdjustedY        = MousePosition.Y - Inset.Y

    return AbsolutePosition.X <= MousePosition.X
        and MousePosition.X <= AbsolutePosition.X + AbsoluteSize.X
        and AbsolutePosition.Y <= AdjustedY
        and AdjustedY <= AbsolutePosition.Y + AbsoluteSize.Y
end

--------------------------------------------------------------------------------
-- lc : gui_element_check
-- Also inlined verbatim as create_gui_button inside anticheat_gui_setup.
-- Returns the button AND a consume-flag closure: calling it reads the click flag
-- and resets it to false.
--
-- Both `while true` wrappers are one-shots (156 < 39 and 173 <= 58 are false).
-- Property write order is the original's.
--------------------------------------------------------------------------------
function Bubble.CreateGuiElement(Context, Parent, ElementName, Position, Size)
    local Button = Context.Instance.new("TextButton")

    Button["Name"]     = ElementName
    Button["Position"] = Position
    Button["Size"]     = Size

    Button["BackgroundTransparency"] = 0.99
    Button["BorderSizePixel"]        = 0
    Button["Text"]                   = ""
    Button["AutoButtonColor"]        = false
    Button["Visible"]                = true
    Button["Active"]                 = true
    Button["Selectable"]             = false

    Button["Parent"] = Parent

    local ClickedFlag = Cell(false)
    Button["MouseButton1Down"]:Connect(Bubble.SetFlagTrue(ClickedFlag))

    return Button, Bubble.ConsumeFlag(ClickedFlag)
end

--------------------------------------------------------------------------------
-- jc : mouse_input_check
-- Also inlined verbatim as on_gui_mouse_input inside anticheat_gui_setup.
--
-- GuiWatch replaces the eleven positional bundle cells:
--   [1]  UserInputService        [2]  StarterGui
--   [3]  DevConsoleVisibleFlag   [4]  PendingClickFlag
--   [5]  SafeResume (Context)    [6]  Report (Context)
--   [7]  MissCount               [8]  BoundsCheck
--   [9]  ButtonList              [10] ipairs (Context)
--   [11] task (Context)
--
-- GameProcessed is accepted and never read. Preserved.
-- The per-entry holder the original builds is decorative (written once, read
-- once, never mutated), so the record is passed straight through.
--------------------------------------------------------------------------------
function Bubble.MouseInputCheck(Context, GuiWatch, InputObject, GameProcessed)
    if InputObject["UserInputType"] ~= Enum["UserInputType"]["MouseButton1"] then
        return
    end

    Context.SafeResume(
        Bubble.CheckDevConsoleVisible(GuiWatch.StarterGui, GuiWatch.DevConsoleVisible))

    if GuiWatch.DevConsoleVisible.Value then
        return
    end
    if GuiWatch.PendingClick.Value then
        return
    end

    local MouseLocation = GuiWatch.UserInputService:GetMouseLocation()

    for _, GuiEntry in Bubble.GenericIterator(Context.Ipairs(GuiWatch.ButtonList.Value)) do
        local Button = GuiEntry["Button"]
        if Button["Visible"] then
            if GuiWatch.BoundsCheck(Button, MouseLocation) then
                GuiWatch.PendingClick.Value = true
                Context.Task.defer(function()
                    return Bubble.CheckClickedObject(
                        Context, GuiWatch.PendingClick, GuiWatch.MissCount, GuiEntry)
                end)
                return
            end
        end
    end
end

--------------------------------------------------------------------------------
-- J : anticheat_gui_setup
-- 49-state dispatcher. Reachable shape:
--   77 -> 12 -> 75 -> 15 -> 152 -> 61 -> 229 -> 41 -> 192
--   192 -> 131 (touch) | 245 -> 131
--   131 -> 28 (return) | 87
--   87 -> 251 -> 92 -> 253 -> 39/246 -> 246 -> 94
--   94 -> 66 -> 84 -> 14 -> 159 -> 101/54 -> 54 -> 37
--   37 -> 3 -> 200 -> 108 -> 0 -> 143 -> 198 -> 252 -> 178 -> 242
--   242 -> 23 -> 53 -> 205 -> 17 -> 26 -> 230 (return)
--
-- Note the THREE Instance.new("ScreenGui") calls at 251, 66 and 3. Only the
-- third is parented. The first two are validation probes and are leaked.
--------------------------------------------------------------------------------
function Bubble.AnticheatGuiSetup(Context)
    local Report      = Context.Report
    local SafeResume  = Context.SafeResume
    local InstanceLib = Context.Instance
    local Game        = Context.Game

    TableInsert(Context.NameList, Context.EncodeName("I Hate Formulas"))

    -- NUL-padded service names: a hook that string-matches "GuiService" misses these.
    local GuiService = Game:GetService("GuiService\0")
    local StarterGui = Game:GetService("StarterGui\0")
    local PlayerGui  = Context.Player:WaitForChild("PlayerGui")

    if Context.UserInputService.TouchEnabled then
        return
    end
    if not Context.UserInputService.MouseEnabled then
        return
    end

    local function Validate(Target, PropertyName, ExpectedType)
        local Ok, Error = SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Target, PropertyName, ExpectedType)
        end)
        if not Ok then
            if Error then
                Report(Error)
            else
                Report("Unknown.")
            end
        end
    end

    -- Probe-only ScreenGuis. Never parented, never destroyed.
    Validate(InstanceLib.new("ScreenGui"), "DisplayOrder", "number")
    Validate(InstanceLib.new("ScreenGui"), "AutoLocalize", "boolean")

    local ScreenGui = InstanceLib.new("ScreenGui")
    ScreenGui["Name"]           = "Pritiot_" .. math.random(10000, 99999)
    ScreenGui["ResetOnSpawn"]   = false
    ScreenGui["IgnoreGuiInset"] = true
    ScreenGui["DisplayOrder"]   = 2147483647
    ScreenGui["Parent"]         = PlayerGui

    local GuiWatch = {
        UserInputService  = Context.UserInputService,
        StarterGui        = StarterGui,
        DevConsoleVisible = Cell(nil),
        PendingClick      = Cell(false),
        MissCount         = Cell(0),
        ButtonList        = Cell({}),
        BoundsCheck       = function(GuiObject, MousePosition)
            return Bubble.GuiBoundsCheck(GuiService, GuiObject, MousePosition)
        end,
    }

    -- One honeypot button, flush into the bottom-right corner.
    local Button, WasClicked = Bubble.CreateGuiElement(
        Context,
        ScreenGui,
        "Pritiot_IY",
        UDim2.new(1, -250, 1, -220),
        UDim2.new(0, 250, 0, 220)
    )

    TableInsert(GuiWatch.ButtonList.Value, {
        Button  = Button,
        Clicked = WasClicked,
    })

    Context.UserInputService["InputBegan"]:Connect(function(InputObject, GameProcessed)
        return Bubble.MouseInputCheck(Context, GuiWatch, InputObject, GameProcessed)
    end)
end

--==============================================================================
-- PART 7 / 8 : Blacklist, actor handshake & script monitors
--==============================================================================

--------------------------------------------------------------------------------
-- ma : changelog_fullname_check
-- Also inlined verbatim as validate_error_source inside scriptcontext_signal_check.
--
-- ScriptContext.Error hands us (Message, Stack, ScriptInstance). If we cannot read
-- the script's full name AND the message isn't ours, it came from somewhere else.
-- The second parameter is accepted and never read.
--------------------------------------------------------------------------------
function Bubble.ChangelogFullNameCheck(Context, Message, _Stack, ScriptInstance)
    local Ok = Context.SafeResume(function()
        return ScriptInstance:GetFullName()
    end)
    if not Ok and not Message:find("changelogs:") then
        Context.Report("Unknown string. [0x1]")
    end
end

--------------------------------------------------------------------------------
-- q : scriptcontext_signal_check
-- 27-state dispatcher. Reachable shape:
--   119 -> 40 -> 98 -> 238 -> 191 -> 179 -> 16 -> 217/143 -> 143 -> 215 -> 41
--   41 -> 29 -> 77 -> 10 -> 216 -> 12 -> 151
--   151 -> 142 (tick) | 28 (return)
--   142 -> 123 -> 243 -> 189 | 189
--   189 -> 206 -> 12 (loop)
--
-- The two no-op connections are permanent. Only the changelog connection is
-- torn down and rebuilt on each 5-second tick.
-- `v1341 = nil` at states 77 and 189 are dead stores.
--------------------------------------------------------------------------------
function Bubble.ScriptContextSignalCheck(Context)
    local Report        = Context.Report
    local ScriptContext = Context.Game:GetService("ScriptContext")

    TableInsert(Context.NameList, Context.EncodeName("RBXScriptSignality"))

    local Ok, Error = Context.SafeResume(function()
        return Bubble.ValidateSignalMember(Context, ScriptContext, "Error", "RBXScriptSignal")
    end)
    if not Ok then
        if Error then Report(Error) else Report("Unknown.") end
    end

    ScriptContext.Error:Connect(Bubble.IgnoreErrorB) -- noop_ja, connected FIRST
    ScriptContext.Error:Connect(Bubble.IgnoreErrorA) -- noop_la, connected SECOND

    local function OnScriptError(Message, Stack, ScriptInstance)
        return Bubble.ChangelogFullNameCheck(Context, Message, Stack, ScriptInstance)
    end

    local Connection = ScriptContext.Error:Connect(OnScriptError)

    while Context.Task.wait(5) do
        if Connection then
            Connection:Disconnect()
        end
        Connection = ScriptContext.Error:Connect(OnScriptError)
    end
end

--------------------------------------------------------------------------------
-- ya : classname_defer_check
-- The `while true ... if 205 <= 138` wrapper is a one-shot.
--------------------------------------------------------------------------------
function Bubble.ClassnameDeferCheck(Context, ClassList, Predicate, DescendantSeenFlag, Descendant)
    DescendantSeenFlag.Value = true

    if Context.Table.find(ClassList, Descendant["ClassName"]) then
        Context.Task.defer(function()
            if not Predicate(Descendant) then
                Context.Report("Blacklisted method. [0x1]")
            end
        end)
    end
end

--------------------------------------------------------------------------------
-- t : descendant_blacklist_monitor
-- NOTE the casing split: validation uses "DescendantAdded", the connection uses
-- "descendantAdded". Preserved verbatim — do not normalise either one.
--------------------------------------------------------------------------------
function Bubble.DescendantBlacklistMonitor(Context, ClassList, Predicate, DescendantSeenFlag)
    TableInsert(Context.NameList, Context.EncodeName("BlacklistMethods"))

    local Ok, Error = Context.SafeResume(function()
        return Bubble.ValidateSignalMember(Context, Context.Game, "DescendantAdded", "RBXScriptSignal")
    end)
    if not Ok then
        if Error then Context.Report(Error) else Context.Report("Unknown.") end
    end

    Context.Game["descendantAdded"]:Connect(function(Descendant)
        return Bubble.ClassnameDeferCheck(
            Context, ClassList, Predicate, DescendantSeenFlag, Descendant)
    end)
end

-- The 15-entry class list the main loop builds at states 170 / 55 / 38.
-- Order is the original's slot order.
Bubble.BlacklistedClassNames = {
    "BodyVelocity",          -- [1]
    "BodyGyro",              -- [2]
    "BodyForce",             -- [3]
    "BodyAngularVelocity",   -- [4]
    "BodyThrust",            -- [5]
    "BodyPosition",          -- [6]
    "VectorForce",           -- [7]
    "AngularVelocity",       -- [8]
    "LinearVelocity",        -- [9]
    "AlignPosition",         -- [10]
    "AlignOrientation",      -- [11]
    "RocketPropulsion",      -- [12]
    "SelectionBox",          -- [13]
    "SelectionSphere",       -- [14]
    "Highlight",             -- [15]
}

--------------------------------------------------------------------------------
-- Cc : parse_rbxasset_id
-- Pattern is `^rbxasset://([^/]+)` — TWO slashes, so it matches rbxasset:// paths,
-- not rbxassetid:// URLs. Returns true when the first path segment is NOT allowed.
--------------------------------------------------------------------------------
function Bubble.ParseRbxAssetId(AllowedPrefixes, TableLib)
    return function(AssetPath)
        local FirstSegment = AssetPath:match("^rbxasset://([^/]+)")
        if FirstSegment then
            return TableLib.find(AllowedPrefixes, FirstSegment) == nil
        end
        return false
    end
end

--------------------------------------------------------------------------------
-- S : asset_blacklist_check
-- Also inlined verbatim as build_asset_blacklist inside the main loop.
--
-- ⚠ The 28-entry blacklist below is DEAD. It is built, wrapped in a holder, and
-- then the function returns nothing. Nothing in the script ever reads it.
-- The allowed-prefix list is captured by the parser closure, and that closure is
-- also discarded. Kept in full, not deleted.
--
-- The `97 <= 130` guard is constant true (adds the last 9 IDs); the following
-- `240 < 213` guard is constant false, so the prefix list is always populated.
--------------------------------------------------------------------------------
function Bubble.AssetBlacklistCheck(Context)
    TableInsert(Context.NameList, Context.EncodeName("SlopGamingChair"))

    local BlacklistedAssets = {
        ["rbxassetid://5034718129"]     = true,
        ["rbxassetid://5642310344"]     = true,
        ["rbxassetid://5642383285"]     = true,
        ["rbxassetid://5034718180"]     = true,
        ["rbxassetid://5054663650"]     = true,
        ["rbxassetid://5034768003"]     = true,
        ["rbxassetid://1427967925"]     = true,
        ["rbxassetid://5060023708"]     = true,
        ["rbxassetid://5448127505"]     = true,
        ["rbxassetid://6234266378"]     = true,
        ["rbxassetid://6401617475"]     = true,
        ["rbxassetid://6425281788"]     = true,
        ["rbxassetid://1281023007"]     = true,
        ["rbxassetid://1072518406"]     = true,
        ["rbxassetid://1072518502"]     = true,
        ["rbxassetid://2764171053"]     = true,
        ["rbxassetid://6578871732"]     = true,
        ["rbxassetid://6578933307"]     = true,
        ["rbxassetid://6579106223"]     = true,
        -- second block, added under the constant-true guard
        ["rbxassetid://1204397029"]     = true,
        ["rbxassetid://4702850565"]     = true,
        ["rbxassetid://5587865193"]     = true,
        ["rbxassetid://11702779517"]    = true,
        ["rbxassetid://13363121645"]    = true,
        ["rbxassetid://137842439297855"] = true,
        ["rbxassetid://1352543873"]     = true,
        ["rbxassetid://6065821596"]     = true,
        ["rbxassetid://6065775281"]     = true,
    }

    local AllowedPrefixes = {
        "avatar",      -- [1]
        "configs",     -- [2]
        "fonts",       -- [3]
        "models",      -- [4]
        "sky",         -- [5]
        "sounds",      -- [6]
        "textures",    -- [7]
        "LuaPackages", -- [8]
    }

    -- Built and discarded. BlacklistedAssets is never referenced again.
    local _ = Bubble.ParseRbxAssetId(AllowedPrefixes, Context.Table)
    return
end

--------------------------------------------------------------------------------
-- Dc : main_ac_actor_detection
-- Affine dispatcher, fully traced. Register rotation at the bottom of every
-- iteration is `v1174 = v1165; v1165 = v1179` — note v1174 picks up the value the
-- branch JUST wrote into v1165, which is how the bundle cells line up.
--
-- Success path (23 steps):
--   57 -> 99 -> 219 -> 251 -> 14 -> 2 -> 237 -> 75 -> 59 -> 134 -> 197 -> 33
--   -> 47 -> 130 -> 160 -> 68 -> 242 -> 232 -> 157 -> 30 -> 138 -> 201 -> 163 (ret)
-- Error paths:
--   130 -(fail)-> 17 -> 179 -> 107 (report) -> 160 -> 68 ...
--   130 -(fail, nil err)-> 49 -> 84 (report "Unknown.") -> 160 -> 68 ...
--   232 -(fail)-> 38 -> 29 -> 166 (report) -> 157 -> 30 ...
--   232 -(fail, nil err)-> 228 -> 39 (report "Unknown.") -> 157 -> 30 ...
--------------------------------------------------------------------------------
function Bubble.MainActorDetection(Context)
    local Report      = Context.Report
    local InstanceLib = Context.Instance

    local function ReportUndetectedBait()
        Report("Hello why is my anticheat undetected? [0x67]")
    end
    local function ReportNoDestroy()
        Report("no destroy pls.. [-0x38F1A4]")
    end

    -- Creation order is the dispatcher's.
    local DecoyScript = InstanceLib.new("LocalScript", Context.ReplicatedFirst)
    local HandshakeEvent = InstanceLib.new("RemoteEvent", Context.ReplicatedStorage)
    local Actor          = InstanceLib.new("Actor") -- no parent: orphaned
    local ActorScript    = InstanceLib.new("LocalScript", Actor)
    local NamedScript    = InstanceLib.new("LocalScript", Actor)

    -- Naming order is also the dispatcher's: random name first, then the rest.
    NamedScript["Name"]    = Context.RandomName()
    ActorScript["Name"]    = "main_ac"
    Actor["Name"]          = "Actor"
    HandshakeEvent["Name"] = "HandshakeEvent"
    DecoyScript["Name"]    = "alt-ac-2023"

    local function Validate(Target)
        local Ok, Error = Context.SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Target, "Destroying", "RBXScriptSignal")
        end)
        if not Ok then
            if Error then Report(Error) else Report("Unknown.") end
        end
    end

    Validate(DecoyScript)
    Validate(HandshakeEvent)

    -- Destroy baits: anything that removes either object reports.
    DecoyScript["Destroying"]:Connect(ReportNoDestroy)
    HandshakeEvent["Destroying"]:Connect(ReportUndetectedBait)
end

--------------------------------------------------------------------------------
-- Lc : localscript_name_check
-- Also inlined as check_localscript_children inside localscript_spawn_check.
--
-- Renames every NON-LocalScript child of the container. When the container is
-- `game`, that means every service. ypcall swallows the failure on a clean
-- client; a success means Name writes are being intercepted.
--
-- `ypcall` is the legacy Roblox global, not a typo for pcall. Kept.
-- The per-child holder is decorative, so the child is passed directly.
--------------------------------------------------------------------------------
function Bubble.LocalScriptNameCheck(Container, RandomName)
    for _, Child in Bubble.GenericIterator(Container:GetChildren()) do
        if not Child:IsA("LocalScript") then
            ypcall(function()
                Child["Name"] = RandomName()
            end)
        end
    end
end

--------------------------------------------------------------------------------
-- Ec : localscript_spawn_check
-- 55-state dispatcher, fully reducible. Every opaque predicate on the reachable
-- path is constant, so the graph is a straight line of ten identical
-- create-and-name blocks followed by a spawn, looping on a 5-second tick.
--
-- ⚠ Ten LocalScripts parented to `game` per tick, never destroyed.
--------------------------------------------------------------------------------
function Bubble.LocalScriptSpawnCheck(Context)
    local InstanceLib = Context.Instance
    local HttpService = Context.HttpService
    local Game        = Context.Game

    local function SpawnNamedLocalScript()
        local Script = InstanceLib.new("LocalScript", Game)
        Script["Name"] = HttpService:GenerateGUID(false):upper()
    end

    while Context.Task.wait(5) do
        SpawnNamedLocalScript() -- 1  (state 242)
        SpawnNamedLocalScript() -- 2  (state 217)
        SpawnNamedLocalScript() -- 3  (state 100)
        SpawnNamedLocalScript() -- 4  (state 210)
        SpawnNamedLocalScript() -- 5  (state 220)
        SpawnNamedLocalScript() -- 6  (state 161)
        SpawnNamedLocalScript() -- 7  (state 86)
        SpawnNamedLocalScript() -- 8  (state 219)
        SpawnNamedLocalScript() -- 9  (state 160)
        SpawnNamedLocalScript() -- 10 (state 168)

        Context.Task.spawn(function()
            return Bubble.LocalScriptNameCheck(Game, Context.RandomName)
        end)
    end
end

--------------------------------------------------------------------------------
-- V : idle_spawn_loop
-- The `while true ... if 169 <= 166` wrapper is a one-shot.
--------------------------------------------------------------------------------
function Bubble.IdleSpawnLoop(Context)
    TableInsert(Context.NameList, Context.EncodeName("ngl imma take a nap lmk"))

    Context.Task.spawn(function()
        return Bubble.MainActorDetection(Context)
    end)
    Context.Task.spawn(function()
        return Bubble.LocalScriptSpawnCheck(Context)
    end)
end

--==============================================================================
-- PART 8 / 8 : Kick guard, main loop, entry point
--==============================================================================

--------------------------------------------------------------------------------
-- M : coroutine_create_resume   (Context.SafeResume)
-- Captures exactly TWO results. Do not tail-return resume().
--------------------------------------------------------------------------------
function Bubble.CoroutineCreateResume(CoroutineLib)
    return function(TargetFunction, ...)
        local Thread = CoroutineLib.create(TargetFunction)
        local Ok, Result = CoroutineLib.resume(Thread, ...)
        return Ok, Result
    end
end

--------------------------------------------------------------------------------
-- Bundle-driven decoder variants. Same algorithms as Part 1, but the primitives
-- arrive as bundle cells instead of being captured from the stdlib.
--------------------------------------------------------------------------------

-- Rc : xor_string_decode_builder  (reverse key walk)
function Bubble.XorStringDecodeBuilder(Environment, Primitives)
    return function(Encoded, Key)
        local Char, Byte, BitXor = Primitives[1].Value, Primitives[2].Value, Primitives[3].Value
        local Output = ""
        for Index = 1, #Encoded do
            local KeyIndex = #Key - ((Index - 1) % #Key)
            Output = Output .. Char(BitXor(Byte(Encoded, Index), Byte(Key, KeyIndex)))
        end
        return Output
    end
end

-- Pc : xor_string_decode_builder_alt  (forward key walk)
function Bubble.XorStringDecodeBuilderAlt(Environment, Primitives)
    return function(Encoded, Key)
        local Char, Byte, BitXor = Primitives[1].Value, Primitives[2].Value, Primitives[3].Value
        local Output = ""
        for Index = 1, #Encoded do
            local KeyIndex = ((Index - 1) % #Key) + 1
            Output = Output .. Char(BitXor(Byte(Encoded, Index), Byte(Key, KeyIndex)))
        end
        return Output
    end
end

-- Uc : base85_block_decoder   (bundle: char, band, rshift)
function Bubble.Base85BlockDecoder(Environment, Primitives)
    return function(Group)
        local Char, Band, Rshift = Primitives[1].Value, Primitives[2].Value, Primitives[3].Value
        local Accumulator = 0
        for Position = 1, 5 do
            local Character = Group:sub(Position, Position)
            Accumulator = Accumulator * 85
                + StringFind(Base85Alphabet, Character, 1, true) - 1
        end
        return Char(Rshift(Accumulator, 24),
                    Band(Rshift(Accumulator, 16), 255),
                    Band(Rshift(Accumulator, 8), 255),
                    Band(Accumulator, 255))
    end
end

-- Tc : block5_decode_builder   (bundle: gsub, band, char, rshift)
function Bubble.Block5DecodeBuilder(Environment, Primitives)
    return function(Encoded)
        local DecodeGroup = Bubble.Base85BlockDecoder(Environment,
            { Primitives[3], Primitives[2], Primitives[4] })
        local Remainder = #Encoded % 5
        if Remainder == 0 then
            return (Primitives[1].Value(Encoded, ".....", DecodeGroup))
        end
        local Padding = 5 - Remainder
        Encoded = Encoded .. StringRep("~", Padding)
        local Decoded = Primitives[1].Value(Encoded, ".....", DecodeGroup)
        return Decoded:sub(1, -(Padding + 1))
    end
end

--------------------------------------------------------------------------------
-- ea / fa : humanoid reset setters
--------------------------------------------------------------------------------
function Bubble.SetWalkSpeed16(Humanoid)
    return function() Humanoid["WalkSpeed"] = 16 end
end

function Bubble.SetJumpPower35(Humanoid)
    return function() Humanoid["JumpPower"] = 35 end
end

--------------------------------------------------------------------------------
-- m : kick_message_format   (main-loop alias: kick_player)
-- 8-step rotating-register dispatcher, fully reducible.
--
-- When Message is nil the flag is still set, the print is skipped, and the
-- concat at the end RAISES. That is the original behaviour (see Part 5's note
-- about Report(nil) from StringTamperDetection).
--
-- Kick is dot-called with correct self, so colon form would be equivalent;
-- kept dot-form per the file's convention.
--------------------------------------------------------------------------------
function Bubble.FormatKickMessage(Context, Message)
    Context.KickAttempted.Value = true

    if Message ~= nil then
        print("dete\0cted: " .. Message)
    end

    local PlayersService = Context.Game.FindService(Context.Game, "Players\0\0\0\0\0\0\0")
    local LocalPlayer = PlayersService["LocalPlayer"]
    local FullMessage = "You were kicked for: "
        .. (Message .. " | Pritiot's Secure Anticheat")

    LocalPlayer.Kick(LocalPlayer, FullMessage)
end

--------------------------------------------------------------------------------
-- _c : module_script_resolve
-- Any-case read of "script" reports and hands back a fresh ModuleScript.
--------------------------------------------------------------------------------
function Bubble.ModuleScriptResolve(Report, OriginalEnvironment, InstanceLib)
    return function(_, Key)
        if tostring(Key):lower() == "script" then
            Report(".")
            return InstanceLib.new("ModuleScript")
        end
        return OriginalEnvironment.Value[Key]
    end
end

--------------------------------------------------------------------------------
-- F : index_metatable_setup   (main-loop alias: setup_script_environment)
-- No __newindex: global writes land in the proxy, reads fall through to the
-- captured environment, and "script" is trapped.
--------------------------------------------------------------------------------
function Bubble.IndexMetatableSetup(Context)
    local OriginalEnvironment = Cell(Context.Getfenv())
    local Proxy = {}

    Context.SetMetatable(Proxy, {
        __index = Bubble.ModuleScriptResolve(Context.Report, OriginalEnvironment, Context.Instance),
    })

    setfenv(1, Proxy)
end

--------------------------------------------------------------------------------
-- P : property_change_monitor   (main-loop alias: setup_destroying_monitor)
-- Renames the target and its parent, then validates two members.
-- The `222 <= 195` guard is constant false; the inner while is a one-shot.
--------------------------------------------------------------------------------
function Bubble.PropertyChangeMonitor(Context, Target)
    Target["Name"] = Context.RandomName()
    Target["Parent"]["Name"] = Context.RandomName()

    local function Validate(PropertyName, ExpectedType)
        local Ok, Error = Context.SafeResume(function()
            return Bubble.ValidateSignalMember(Context, Target, PropertyName, ExpectedType)
        end)
        if not Ok then
            if Error then Context.Report(Error) else Context.Report("Unknown.") end
        end
    end

    Validate("Destroying", "RBXScriptSignal")
    Validate("GetPropertyChangedSignal", "function")
end

--------------------------------------------------------------------------------
-- Kick calling-convention probes. Every one must RAISE on a clean client.
--------------------------------------------------------------------------------

function Bubble.KickCallWithArgs(Workspace, Player)      -- cc : wrong receiver
    return function() Workspace.Kick(Workspace, Player, "test") end
end

function Bubble.KickCallNormal(Player)                   -- dc : no self
    return function()
        local Kick = Player["Kick"]
        return Kick() == nil
    end
end

function Bubble.KickCallLowerMixed(Player)               -- fc
    return function() Player["kiCk"](Player) end
end

function Bubble.KickCallErrorBait(Player)                -- ec
    -- `true + "hi"` must stay a RUNTIME error. Do not precompute it.
    return function() Player.Kick(Player, true + "hi") end
end

function Bubble.KickCallMixedCaseNoSelf(Player)          -- gc
    return function()
        local Kick = Player["KICk"]
        return Kick()
    end
end

function Bubble.KickCallMixedCase(Player)                -- hc
    return function() return Player.KICk(Player) end
end

--------------------------------------------------------------------------------
-- I : anti_kick_guard
-- 45-state dispatcher. All nine "reconvergent cycles" are exitless part floods:
--   98<->75, 109<->154, 14<->94, 125<->195, 146<->251  (unconditional)
--   33<->9   (240 < 213  false)
--   221<->73 (93 <= 91   false)
--   199<->223(235 < 60   false)
--   136<->191(10 <= 96   true)
--
-- All six probes EXECUTE first (states 133,11,123,157,28,165), then the nine
-- checks run in the order below. Execution order and check order differ; both
-- are preserved.
--------------------------------------------------------------------------------
function Bubble.AntiKickGuard(Context)
    local Player      = Context.Player
    local Workspace   = Context.Workspace
    local SafeResume  = Context.SafeResume
    local InstanceLib = Context.Instance

    TableInsert(Context.NameList, Context.EncodeName("LeAntiKick"))

    local function FloodParts()
        while true do
            InstanceLib.new("Part", Workspace)
        end
    end

    while Context.Task.wait() do
        local WrongReceiverOk = SafeResume(Bubble.KickCallWithArgs(Workspace, Player))
        local NilReturnOk, NilReturnResult = SafeResume(Bubble.KickCallNormal(Player))
        local LowerMixedOk, LowerMixedError = SafeResume(Bubble.KickCallLowerMixed(Player))
        local BadArgumentOk = SafeResume(Bubble.KickCallErrorBait(Player))
        local MixedNoSelfOk = SafeResume(Bubble.KickCallMixedCaseNoSelf(Player))
        local MixedCaseOk = SafeResume(Bubble.KickCallMixedCase(Player))

        if WrongReceiverOk then FloodParts() end                                  -- 165
        if NilReturnOk == true then FloodParts() end                              -- 35
        if not StringFind(tostring(NilReturnResult),
            "Expected ':' not '.' calling member function Kick") then
            FloodParts()                                                          -- 72
        end
        if NilReturnResult == true then FloodParts() end                          -- 88
        if LowerMixedOk then FloodParts() end                                     -- 196
        if not StringFind(tostring(LowerMixedError),
            "kiCk is not a valid member") then
            FloodParts()                                                          -- 142
        end
        if BadArgumentOk then FloodParts() end                                    -- 90
        if MixedNoSelfOk then FloodParts() end                                    -- 151
        if MixedCaseOk then FloodParts() end                                      -- 52
    end
end

--------------------------------------------------------------------------------
-- The changelog banner, verbatim. Spawned through `error` as the final act.
-- Kept in escaped form so the trailing whitespace survives transcription.
--
-- Rendered:
--                .__  __  .__        __
--   _____________|__|/  |_|__| _____/  |_
--   \____ \_  __ \  \   __\  |/  _ \   __\
--   |  |_> >  | \/  ||  | |  (  <_> )  |
--   |   __/|__|  |__||__| |__|\____/|__|
--   |__|
--
--   changelogs:
--   * v0.21 [i skipped a few because i said so]
--
--   # Client
--   + Fixed issues.
--
--   # Server
--   + What is the server
--------------------------------------------------------------------------------
local CHANGELOG_BANNER = "\n             .__  __  .__        __\n_____________|__|/  |_|__| _____/  |_\n\\____ \\_  __ \\  \\   __\\  |/  _ \\   __\\\n|  |_> >  | \\/  ||  | |  (  <_> )  |  \n|   __/|__|  |__||__| |__|\\____/|__|\n|__|\n\nchangelogs:\n* v0.21 [i skipped a few because i said so]\n\n# Client\n+ Fixed issues.\n\n# Server\n+ What is the server\n\n"

--------------------------------------------------------------------------------
-- k : anticheat_main_loop
-- 120-state dispatcher, ~100 reachable. Fully reducible: the seven typeof
-- branches report and continue, everything else is a straight line.
--
-- Reachable path:
--   15 92 248 104 101 72 195 155 33 160 123 76 66 133 35 150 239 236 115 230
--   97 219 212 43 205 232 189 25 26 228 51 154 171 36 153 126 110 50 140 44
--   105 223 109 165 124 62 129 252 81 99 244 56 246 108 64 23 184 88 185 125
--   87 233 77 170 55 38 199 175 75 0 27 79 121 100 227 7 41 137 2 37 132 234
--   107 96 221 231 4 94 180 164 90 151 102 74 84 176 188 213 218 238 98 61
--   191 250 1 42(return)
--------------------------------------------------------------------------------
function Bubble.AnticheatMainLoop(Environment)
    return function(...)
        ------------------------------------------------------------------
        -- 15 / 92 / 248 / 104 : detach the script tree and rebind `script`.
        ------------------------------------------------------------------
        local OriginalParent = script["Parent"]
        local AcChild = OriginalParent:WaitForChild("ac")

        script["Parent"]["Parent"] = nil
        script["Parent"] = nil
        script = AcChild

        local ScriptCell = Cell(script)
        local RandomNameCell = Cell(Environment.RandomCharacterString)

        ------------------------------------------------------------------
        -- 72 .. 230 : services. Every name is NUL-padded.
        -- LogService and ContentProvider are resolved and discarded.
        ------------------------------------------------------------------
        local Game = game
        local PlayersService   = Game.FindService(Game, "Players\0\0\0\0\0\0\0")
        local RunService       = Game.FindService(Game, "RunService\0\0\0\0\0\0\0")
        local _LogService      = Game.FindService(Game, "LogService\0\0\0\0\0\0\0")
        local ScriptContext    = Game.FindService(Game, "ScriptContext\0\0\0\0\0\0\0")
        local _ContentProvider = Game.FindService(Game, "ContentProvider\0\0\0\0\0\0\0")
        local LocalPlayer      = PlayersService["LocalPlayer"]
        local ReplicatedFirst  = Game.FindService(Game, "ReplicatedFirst\0\0\0\0\0\0\0")
        local ReplicatedStorage = Game.FindService(Game, "ReplicatedStorage\0\0\0\0\0\0\0")
        local UserInputService = Game.FindService(Game, "UserInputService\0\0\0\0\0\0\0")

        ------------------------------------------------------------------
        -- 212 / 43 : ⚠ HARD CRASH ON A CLEAN CLIENT.
        -- `Stats` is not a Roblox global, so this is nil and calling it raises
        -- here — before any detection is spawned. Kept verbatim. The likely
        -- original was a GetService("Stats") lookup, but that is a guess and
        -- is NOT applied. Re-dump states 212 and 43.
        ------------------------------------------------------------------
        local StatsService = Stats
        StatsService()

        local HttpService = Game.FindService(Game, "HttpService\0\0\0\0\0\0\0")

        ------------------------------------------------------------------
        -- 189 .. 171 : library capture.
        ------------------------------------------------------------------
        local Print, Warn, Gcinfo = print, warn, gcinfo
        local TypeOf, ProtectedCall, GetMetatable = typeof, xpcall, getmetatable
        local SetMetatable, Table, InstanceLib = setmetatable, table, Instance
        local Os = os
        local Coroutine = coroutine
        local SafeResume = Bubble.CoroutineCreateResume(Coroutine)
        local Task, Math, String, Debug = task, math, string, debug
        local Getfenv, Error, Select = getfenv, error, select

        ------------------------------------------------------------------
        -- 36 : the reporter.
        ------------------------------------------------------------------
        local Context = {
            Game = Game, Workspace = workspace, Player = LocalPlayer,
            Instance = InstanceLib, Table = Table, Task = Task,
            Coroutine = Coroutine, Debug = Debug, String = String, Math = Math,
            TypeOf = TypeOf, ProtectedCall = ProtectedCall,
            GetMetatable = GetMetatable, SetMetatable = SetMetatable,
            Getfenv = Getfenv, ReferenceGetfenv = Getfenv, Select = Select,
            Gcinfo = Gcinfo, Ipairs = ipairs, Warn = Warn,
            SafeResume = SafeResume,
            RunService = RunService, ScriptContext = ScriptContext,
            HttpService = HttpService, UserInputService = UserInputService,
            ReplicatedStorage = ReplicatedStorage,
            ReplicatedFirst = ReplicatedFirst,
            RandomName = Environment.RandomCharacterString,
            KickAttempted = Cell(false),
        }
        Context.Report = function(Message)
            return Bubble.FormatKickMessage(Context, Message)
        end

        ------------------------------------------------------------------
        -- 153 .. 252 : seven library tamper checks. Each reports and continues.
        ------------------------------------------------------------------
        local function CheckLibrary(Library, Reason)
            if TypeOf(Library) ~= "table" then
                Context.Report(Reason)
            end
        end

        CheckLibrary(Os,        "Dete\0cted - Tamp\0ering [0x1]")
        CheckLibrary(Table,     "Dete\0cted - Tamp\0ering [0x2]")
        CheckLibrary(Coroutine, "Dete\0cted - Tamp\0ering [0x3]")
        CheckLibrary(Task,      "Dete\0cted - Tamp\0ering [0x4]")
        CheckLibrary(Debug,     "Dete\0cted - Tamp\0ering [0x5]")
        CheckLibrary(Math,      "Dete\0cted - Tamp\0ering [0x6]")
        CheckLibrary(String,    "Dete\0cted - Tamp\0ering [0x7]")

        ------------------------------------------------------------------
        -- 81 .. 87 : sentinel probes. These fill the three reference holders
        -- consumed by MetamethodHookDetection.
        ------------------------------------------------------------------
        local function ReadSentinel()  return Game["____"] end
        local function CallSentinel()  Game.____(Game) end
        local function ClearSentinel() Game["____"] = nil end
        local function ProbeCallerInfo() return Debug.info(2, "f\0") end

        local NewindexReference = Cell(Select(2, ProtectedCall(ClearSentinel, ProbeCallerInfo)))
        local IndexReference    = Cell(Select(2, ProtectedCall(ReadSentinel,  ProbeCallerInfo)))
        local NamecallReference = Cell(Select(2, ProtectedCall(CallSentinel,  ProbeCallerInfo)))

        ------------------------------------------------------------------
        -- 87 / 233 / 77 : name list, encoder, idle watcher.
        ------------------------------------------------------------------
        Context.NameList = {}
        Context.EncodeName = function(Text)
            return Bubble.EncodeDottedBytes(Text)
        end

        Task.spawn(Bubble.Wait5Loop(Task, ScriptCell))

        ------------------------------------------------------------------
        -- 170 / 55 / 38 : blacklist class list (see Part 7).
        ------------------------------------------------------------------
        local VehicleCache = {}
        local DescendantSeen = Cell(false)
        Context.IsVehicleDescendant = function(Target)
            return Bubble.IsVehicleDescendant(VehicleCache, Target)
        end

        ------------------------------------------------------------------
        -- 199 / 175 : shared hook predicates.
        ------------------------------------------------------------------
        Context.IsCFunctionSource = function(Fn)
            return Bubble.IsCFunctionSource(Debug, Fn)
        end
        Context.CheckFunctionEnvironment = function(Fn)
            return Bubble.CheckFunctionEnvironment(Context, Fn)
        end
        Context.CheckAssertHooks = function()
            return Bubble.CheckAssertHooks(Context)
        end

        ------------------------------------------------------------------
        -- 75 .. 151 : detection spawn order. Do not reorder.
        ------------------------------------------------------------------
        Task.spawn(function()
            return Bubble.DescendantBlacklistMonitor(Context,
                Bubble.BlacklistedClassNames, Context.IsVehicleDescendant, DescendantSeen)
        end)
        Task.spawn(function() return Bubble.NoclipDetection(Context) end)
        Task.spawn(function() return Bubble.SetupWalkSpeedMonitor(Context,
            LocalPlayer, Context.NameList, Context.EncodeName) end)
        Task.spawn(function() return Bubble.AntiKickGuard(Context) end)
        Task.spawn(function() return Bubble.MonitorGravity(Context) end)
        Task.spawn(Bubble.EmptySpawnBody)
        Task.spawn(Bubble.CallPrint(Print))
        Task.spawn(function() return Bubble.AnticheatGuiSetup(Context) end)
        Task.spawn(function()
            return Bubble.EnvironmentIntegrityCheck(Context, Context.NameList,
                Context.EncodeName, NewindexReference, IndexReference, NamecallReference)
        end)
        Task.spawn(function() return Bubble.AssetBlacklistCheck(Context) end)
        Task.spawn(function() return Bubble.IdleSpawnLoop(Context) end)
        Task.spawn(function() return Bubble.ScriptContextSignalCheck(Context) end)
        Task.spawn(Bubble.Wait3(Task))
        Task.spawn(function() return Bubble.SaveInstanceDetection2(Context) end)
        Task.spawn(function() return Bubble.TeleportToolCheckRunner(Context) end)
        Task.spawn(function() return Bubble.TerrainChangeMonitor(Context) end)
        Task.spawn(function() return Bubble.RemoteMetatableBait(Context) end)
        Task.spawn(function() return Bubble.PropertyChangeMonitor(Context, ScriptCell.Value) end)

        ------------------------------------------------------------------
        -- 74 .. 218 : script-level connections.
        ------------------------------------------------------------------
        ScriptCell.Value["Destroying"]:Connect(function()
            Context.Report("larp #1")
        end)
        ScriptCell.Value:GetPropertyChangedSignal("Enabled"):Connect(function()
            return Bubble.LarpEnableToggle(Context, ScriptCell.Value)
        end)

        Task.spawn(function() return Bubble.IndexMetatableSetup(Context) end)
        Task.spawn(Bubble.Wait10Clear(Task, Cell(Context.NameList)))

        ------------------------------------------------------------------
        -- 61 / 191 / 250 / 1 : final state.
        ------------------------------------------------------------------
        Task.spawn(function() return Bubble.RbxSignalHookCheck(Context, DescendantSeen) end)

        ScriptCell.Value["Archivable"] = false
        ScriptCell.Value["LinkedSource"] = "rbxassetid://0"

        Task.spawn(Error, CHANGELOG_BANNER, 0)
        return
    end
end

--------------------------------------------------------------------------------
-- Nc : install_permuted_names — DEAD. The named table replaces it.
-- Kept because it documents the original installer.
--------------------------------------------------------------------------------
function Bubble.InstallPermutedNames(EnvironmentTable, Names, EntryName, ...)
    local Count = #Names
    for Index = 0, Count - 1 do
        EnvironmentTable[Names[(100169 * Index + 62871) % Count + 1]] =
            EnvironmentTable[Index + 1]
    end
    local Entry = EnvironmentTable[EntryName]
    return Entry(EnvironmentTable, Bubble.UnboxValues(Bubble.BoxValues(...)))
end

--------------------------------------------------------------------------------
-- Qd : init_string_decoders — the entry member.
-- NOTE: each factory is CALLED and then REPLACED by the closure it produced.
-- After this runs, Bubble.MakeXorDecoder is a decoder, not a factory.
--------------------------------------------------------------------------------
function Bubble.InitStringDecoders(EnvironmentTable, ...)
    local XorDecoder    = EnvironmentTable:MakeXorDecoder()
    local Base85Decoder = EnvironmentTable:MakeBase85Decoder()
    local XorDecoderAlt = EnvironmentTable:MakeXorDecoderAlt()

    EnvironmentTable.MakeXorDecoder    = XorDecoder
    EnvironmentTable.MakeBase85Decoder = Base85Decoder
    EnvironmentTable.MakeXorDecoderAlt = XorDecoderAlt

    return EnvironmentTable:AnticheatMainLoop()(...)
end

--==============================================================================
-- REPAIR BLOCK
-- Definitions here override the broken ones above. No reason string, NUL pad,
-- or probe calling convention is altered. Items marked DEVIATION change
-- behaviour because the original is unrecoverable from the dump.
--==============================================================================

-- DEVIATION: `Stats` is not a Roblox global. The main loop does
-- `local StatsService = Stats; StatsService()` and dies there on a clean client,
-- before any detection spawns. Shimmed so execution continues.
Stats = function() end

-- DEVIATION: ypcall is absent in some Luau builds.
if ypcall == nil then
    ypcall = pcall
end

-- FIX: utf8.char rejects the surrogate block U+D800..U+DFFF. The original range
-- hits it ~2.5% per character, so an 8-char name threw roughly 1 call in 5.
-- This is called constantly (every service, every 5s). Re-roll instead.
function Bubble.RandomCharacterString()
    local Output = ""
    for _ = 1, 8 do
        local Codepoint
        repeat
            Codepoint = math.random(19000, 99999)
        until Codepoint < 0xD800 or Codepoint > 0xDFFF
        Output = Output .. utf8.char(Codepoint)
    end
    return Output
end

-- FIX: paste-mangled bracket calls. These compiled but indexed a junk key.
function Bubble.FireServerLowerBait(Target)
    return function()
        Target["fireserver"](Target)
    end
end

function Bubble.KickCallLowerMixed(Player)
    return function()
        Player["kiCk"](Player)
    end
end

-- FIX: trailing spaces made table.find never match; blacklist was inert.
Bubble.BlacklistedClassNames = {
    "BodyVelocity", "BodyGyro", "BodyForce", "BodyAngularVelocity",
    "BodyThrust", "BodyPosition", "VectorForce", "AngularVelocity",
    "LinearVelocity", "AlignPosition", "AlignOrientation", "RocketPropulsion",
    "SelectionBox", "SelectionSphere", "Highlight",
}

-- FIX: trailing spaces on every property name and reason string.
function Bubble.CheckWalkSpeedOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["walkSpeed"] ~= Humanoid["WalkSpeed"] then Report("Nice change. [0x1]") end
    if 25 < Humanoid["WalkSpeed"] then Report("Unauthorized action [0x2]") end
    if Humanoid["walkspeed"] ~= nil then Report("Nice change. [0x3]") end
    Context.SafeResume(function() Humanoid["WalkSpeed"] = 16 end)
end

function Bubble.CheckJumpPowerOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["jumpPower"] ~= Humanoid["JumpPower"] then Report("Nice change. [0x1]") end
    if Humanoid["jumppower"] ~= nil then Report("Nice change. [0x3]") end
    if 50 < Humanoid["JumpPower"] then Report("Unauthorized action [0x4]") end
    Context.SafeResume(function() Humanoid["JumpPower"] = 35 end)
end

function Bubble.CheckHipHeightOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["hipHeight"] ~= Humanoid["HipHeight"] then Report("Nice change. [0x1]") end
    if Humanoid["hipheight"] ~= nil then Report("Nice change. [0x3]") end
    if 5 < Humanoid["HipHeight"] then Report("Unauthorized action [0x3]") end
end

function Bubble.CheckJumpHeightOnce(Context, Humanoid)
    local Report = Context.Report
    if Humanoid["jumpHeight"] ~= Humanoid["JumpHeight"] then Report("Nice change. [0x1]") end
    if Humanoid["jumpheight"] ~= nil then Report("Nice change. [0x3]") end
    if 10 < Humanoid["JumpHeight"] then Report("Unauthorized action [0x5]") end
end

-- FIX: three Context fields were read but never assigned. BaitSinks is on the
-- live path; the other two only matter if you wire up the ten dead closures.
local function EnsureContextFields(Context)
    if Context.RawSet == nil then
        Context.RawSet = rawset
    end
    if Context.ProbeTarget == nil then
        -- DEVIATION: identity unrecoverable. getfenv raises on an Instance,
        -- which is what this probe needs so the handler captures getfenv(2).
        Context.ProbeTarget = getfenv
    end
    if Context.BaitSinks == nil then
        -- DEVIATION: eight distinct sinks originally; identities unrecoverable.
        Context.BaitSinks = {
            RequestInternal = warn, Test = warn, TsundereFemboy = warn,
            Tsundere = warn, SouthPark = warn, No = warn,
            Offensive = warn, SouthLarp = warn,
        }
    end
end

local OriginalDebugTimingCheck = Bubble.DebugTimingCheck
function Bubble.DebugTimingCheck(Context)
    EnsureContextFields(Context)
    return OriginalDebugTimingCheck(Context)
end

local OriginalWorkspaceIntegrity = Bubble.CheckWorkspacePropertyIntegrity
function Bubble.CheckWorkspacePropertyIntegrity(Context)
    EnsureContextFields(Context)
    return OriginalWorkspaceIntegrity(Context)
end

local OriginalGlobalFunctionEnv = Bubble.CheckGlobalFunctionEnvironment
function Bubble.CheckGlobalFunctionEnvironment(Context)
    EnsureContextFields(Context)
    return OriginalGlobalFunctionEnv(Context)
end

-- FIX: the main loop wraps NameList in a fresh Cell, so the original clear only
-- nil'd the wrapper and the shared list survived. Clear it in place.
function Bubble.Wait10Clear(TaskLib, TargetCell)
    return function()
        TaskLib.wait(10)
        if type(TargetCell.Value) == "table" then
            table.clear(TargetCell.Value)
        end
        TargetCell.Value = nil
    end
end

--== SELF-CHECK — temporary. Paste above the final return, run once, delete.
do
    local Out = {}
    local function Add(Status, Name, Detail)
        table.insert(Out, "[" .. Status .. "] " .. Name .. (Detail and (" — " .. Detail) or ""))
    end

    if TableInsert == nil then Add("MISSING", "TableInsert local") else Add("ok", "TableInsert") end
    if Stats == nil then Add("MISSING", "Stats global", "main loop halts here") else Add("ok", "Stats") end
    if ypcall == nil then Add("MISSING", "ypcall global") else Add("ok", "ypcall") end

    if string.find(CHANGELOG_BANNER, "\\____", 1, true) then
        Add("ok", "CHANGELOG_BANNER content")
    else
        Add("BROKEN", "CHANGELOG_BANNER content", "backslashes lost")
    end

    if Bubble.BlacklistedClassNames[1] == "BodyVelocity" then
        Add("ok", "BlacklistedClassNames")
    else
        Add("BROKEN", "BlacklistedClassNames", "trailing spaces — never matches")
    end

    local function IndexedKeys(Call)
        local Keys = {}
        local Mock = setmetatable({}, {
            __index = function(_, K) Keys[K] = true; return function() end end,
        })
        pcall(Call, Mock)
        return Keys
    end

    local K1 = IndexedKeys(function(T) return Bubble.FireServerLowerBait(T)() end)
    if K1["fireserver"] then Add("ok", "FireServerLowerBait")
    else Add("BROKEN", "FireServerLowerBait", "mangled index") end

    local K2 = IndexedKeys(function(T) return Bubble.KickCallLowerMixed(T)() end)
    if K2["kiCk"] then Add("ok", "KickCallLowerMixed")
    else Add("BROKEN", "KickCallLowerMixed", "mangled index") end

    local Keys = {}
    local MockHumanoid = setmetatable({}, {
        __index = function(_, K) Keys[K] = true; return 16 end,
        __newindex = function(_, K) Keys[K] = true end,
    })
    pcall(Bubble.CheckWalkSpeedOnce,
        { Report = function() end, SafeResume = function(F) return F() end }, MockHumanoid)
    if Keys["walkSpeed"] then Add("ok", "CheckWalkSpeedOnce keys")
    else Add("BROKEN", "CheckWalkSpeedOnce keys", "trailing spaces") end

    local Failures = 0
    for _ = 1, 300 do
        if not pcall(Bubble.RandomCharacterString) then Failures += 1 end
    end
    if Failures > 0 then
        Add("BROKEN", "RandomCharacterString", Failures .. "/300 raised (surrogates)")
    else
        Add("ok", "RandomCharacterString")
    end

    -- These three report at runtime, when the consumers actually run.
    local function Guard(Name, Field)
        local Original = Bubble[Name]
        Bubble[Name] = function(Context, ...)
            if Context[Field] == nil then
                warn("[SELFCHECK] Context." .. Field .. " MISSING (read by " .. Name .. ")")
            end
            return Original(Context, ...)
        end
    end
    Guard("DebugTimingCheck", "BaitSinks")
    Guard("CheckWorkspacePropertyIntegrity", "RawSet")
    Guard("CheckGlobalFunctionEnvironment", "ProbeTarget")

    warn("=== Bubble self-check ===")
    for _, Line in ipairs(Out) do warn(Line) end
    warn("=== Context fields report separately at runtime ===")
end

return Bubble.InitStringDecoders(Bubble, ...)