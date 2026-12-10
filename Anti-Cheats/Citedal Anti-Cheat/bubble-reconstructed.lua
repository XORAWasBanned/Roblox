-- Bubble - reconstructed source (deobfuscated for readability).
-- 
-- Recovery passes applied, in order:
--   1. runtime string decryption and constant-cache ids -> literals (supplied input)
--   2. control-flow de-flattening: 124 numeric state machines -> if/elseif chains,
--      with 71 acyclic machines unrolled back into straight-line code
--   3. holder/bundle indirection removal (self-referencing { [1]=v, [2]=self, [3]=1 } tables)
--   4. local merging, dead-local removal, single-use temporary inlining
--   5. semantic renaming of the environment-table members
--   6. vararg-laundering removal: 56 box_values/unbox_values identity pairs
--      collapsed back to the plain expression, 4 string-method calls resugared
--   7. MBA decode: mixed boolean-arithmetic padding in 20 constant-cache
--      members folded back to plain bit32 ops (proven identities, Luau-double verified)
--   8. opaque-transition folding: 302 affine state maps (330-state, state+-119)
--      resolved to literals inside their state==N branch; COND and A or B -> if/then/else
--   9. loop recovery: 2 numeric-for machines + 8 acyclic machines
--      rebuilt into for/if/straight-line code; BODY and EXIT work emitted verbatim
--   9b. control-flow structuring: 62 of the remaining dispatchers traced
--      into normal code (constant-limit numeric-for -> for, reducible graphs -> nested
--      while/if with break/continue); 19 left as annotated machines (below)
--   9c. redundant-factory flattening: 11 closure builders whose outer params
--      were all unused collapsed to direct functions (env.X = function() ... end), with
--      19 call sites recv:X() rewritten to recv.X. Builders that capture a
--      dependency bundle and unreferenced dead members keep their factory form (see below)
--   9d. scratch-temp folding: 967 pure feeder assignments folded into their
--      consumers -- 350 calls (v28="Part"; v29=workspace; v27=uXX[13][1]["new"];
--      v27(v28,v29) -> uXX[13][1]["new"]("Part", workspace)) and 244 if-condition sites
--      (v27=p25["ClassName"]; v28="UGCValidationService"; if v27==v28 ->
--      if p25["ClassName"]=="UGCValidationService"). A feeder folds only when it is dead-after
--      the consumer (whole-function backward liveness), uncaptured, and interference-free.
--      while/repeat conditions are excluded (they re-evaluate each iteration).
--      36 provably-invariant bundle cells bp[N][1] resolved to their global
--      (Instance, table, workspace, setmetatable) where every call site agrees; unprovable cells bail
--  10. use-site labelling: 58 bundle cells (uXX[N][1]) tagged with their likely
--      payload from aggregated member evidence, 3 closures tagged by behaviour
--  11. named-env presentation: the positional table + runtime permutation installer
--      rewritten as `local env = {}` then `env.<name> = ...`, ending in the entry call
-- 
-- Passes 7-11 are sound by construction and differential-verified: the base85
-- decoder is byte-identical across 17 inputs, the dispatcher CFG edge set is
-- unchanged by folding, every structured function replays identically under
-- recording mocks across 4 return policies (structuretest.js), every temp-folded
-- function replays identically across 5 policies and every resolved cell matches
-- an independent holder-proof oracle and replays under faithful bundles
-- (foldcalltest.js), the named env table has the same 201 name->value mappings
-- as the permuted original, and the detection string inventory is preserved. No
-- detection branch was dropped or altered.
-- 
-- The environment table below is the script's own stdlib: bit32 wrappers, memoised
-- constant caches, and closure builders. Each member is assigned directly by its
-- recovered semantic name (env.name = ...). This is the post-installation state of
-- the original, which built the table positionally and permuted the 198 members at
-- runtime through env[names[(100169*j + 62871) % 198]] before calling the entry
-- member init_string_decoders(env, ...). The named form is provably equivalent: no
-- member reads env positionally outside the installer, so the permutation can be
-- applied statically. install_permuted_names is kept as a member but no longer called.
-- 
-- Closure builders: many members are `function(deps) return function(args) ... end end`.
-- This is dependency injection, not redundant nesting: the outer function captures a
-- dependency bundle (deps) as an upvalue of the returned detection closure. Those bundles
-- are built at the CALL SITE from locals of the calling function (e.g. anti_kick_guard is
-- called as u950:anti_kick_guard({ v961, v964, ... }) inside the main loop), so they do not
-- exist at the member's top-level scope and cannot be substituted into a direct
-- env.X = function(args). Only the builders whose outer params are provably unused (the
-- inner closure captures nothing) were flattened in pass 9c. The rest keep the factory
-- form because flattening them would either turn a captured dependency into an undefined
-- global or require duplicating/inlining the detection body at every call site. Members
-- with no reference anywhere are dead code; they are preserved verbatim rather than
-- removed, so no detection branch is dropped.
-- 
-- box_values/unbox_values is an identity pair, not a real data structure: box stores
-- a complete value list as { {...}, select("#",...) } and unbox expands it again,
-- nils included. Where a pair is still present, the value crosses a cyclic
-- dispatcher: the box sits in one `state == N` branch and its unbox in another, so
-- joining them would require solving that while loop rather than peeling a wrapper.
-- 
-- Dot-form self calls such as v770.Kick(v770, ...) are deliberately left alone.
-- This script probes Roblox calling conventions and wrong-case member names, then
-- compares the raised error against literals such as "kiCk is not a valid member"
-- and "Expected ':' not '.' calling member function Kick". Rewriting those to
-- colon form would suppress the error being measured. Only receivers provably
-- holding a plain Lua string were resugared.
-- 
-- Identifiers prefixed v/u/p are the decompiler's temporaries, not original names.
-- Each env member carries a comment giving its original obfuscated key. A bundle
-- cell comment "uXX[N][1] ~ LIB (used via ...)" is a best-effort guess from the
-- member names read on that cell across its whole binding; "~" means likely, not
-- certain, and tamper-detection probes may read invalid members on a valid object.
-- Remaining `while true do if state == N ...` loops are dispatchers the structurer
-- proved it could not rewrite safely: irreducible control flow (Luau has no goto,
-- so reconvergent cycles cannot be structured without duplicating code), counted
-- loops whose limit is computed at runtime from a parameter (no constant to verify
-- against), or graphs whose goto-free form would balloon past a readability cap.
-- They are left as readable annotated state machines rather than risk altering a
-- detection branch; each retains a comment listing its states.
local env = {}
env.memo_sub_sd = function(p1, p2, p3, p4)
    -- env.memo_sub_sd  (original key: xd)
    -- kind: bitop
    -- Memoised subtraction over cache sd; formula expressed as mixed boolean-arithmetic.
    p1.memo_cache_sd[p4] = -p3 + p2
    return p1.memo_cache_sd[p4]
end
env.memo_string_xor_gd = function(p5, p6, p7, p8)
    -- env.memo_string_xor_gd  (original key: hd)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Qc over cache gd.
    p5.memo_cache_gd[p8] = p5.make_xor_decoder(p6, p7)
    return p5.memo_cache_gd[p8]
end
env.invoke_indexed_with_args = function(u9, u10)
    -- env.invoke_indexed_with_args  (original key: Nb)
    -- kind: wrapper
    -- Generic wrapper: invokes a bundled indexed function forwarding arguments.
    return function()
        return u10[1][1][u10[3][1]](unpack(u10[2][1]))
    end
end
env.make_block5_decoder = function(p18)
    -- env.make_block5_decoder  (original key: Sc)
    -- kind: closure_builder
    -- Factory returning the 5-char-block decoder closure.
    local l_string = string
    local gsub = l_string.gsub
    local l_bit32 = bit32
    local band = l_bit32.band
    local function decode_base85_string(p286)
        local function decode_base85_group(p54)
            local v56, v57
            v56 = 0
            for v57 = 1, 5, 1 do
                local v67 = p54.sub(p54, v57, v57)
                local v68 = v56 * 85 + ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"):find(v67, 1, true)
                v56 = v68 - 1
            end
            local v60 = l_string.char
            local v61 = l_bit32.rshift(v56, 24)
            local v62 = band(l_bit32.rshift(v56, 16), 255)
            local v63 = band(l_bit32.rshift(v56, 8), 255)
            return v60(v61, v62, v63, band(v56, 255))
        end
        local v288, v289, v290, v291
        v291 = #p286 % 5
        if 0 < v291 then
            v289 = 5 - v291
            v288 = ("~"):rep(v289)
            p286 = p286 .. v288
            v288 = gsub(p286, ".....", decode_base85_group)
            v290 = v291 > 0
            if v290 then
                v289 = 1
                v290 = -(5 - v291) - 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            else
                v289 = 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            end
        else
            v288 = gsub(p286, ".....", decode_base85_group)
            v290 = v291 > 0
            if v290 then
                v289 = 1
                v290 = -(5 - v291) - 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            else
                v289 = 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            end
        end
    end
    return decode_base85_string
end
env.saveinstance_detection_1 = function(u23, u24)
    -- env.saveinstance_detection_1  (original key: ra)
    -- kind: closure_builder
    -- Detects SaveInstance-style exploitation (variant 1).
    return function(p25)
        local v27, v28, v29, v30, v31
        while true do
            if p25["ClassName"] == "UGCValidationService" then
                v30 = 252
                v31 = 182
                u24[1][1]("Detected - Saveinstance [0x1].")
                while true do
                    u24[2][1]["new"]("Part", workspace)
                    if v30 <= v31 then
                        break
                    end
                end
            else
                return
            end
        end
    end
end
env.property_change_monitor = function(u33, u34)
    -- env.property_change_monitor  (original key: P)
    -- kind: closure_builder
    -- Monitors instance property changes.
    return function()
        local v36, v37, v38, v39, v40, v41, v42, v43, v44
        v37 = u34[5][1]
        v38 = u34[3][1]
        v39 = 222
        v40 = 195
        local v49 = v38()
        v37["Name"] = v49
        v37 = v37["Parent"]
        v38 = u34[3][1]
        local v45 = v38()
        v37["Name"] = v45
        v38 = "Destroying"
        v36 = "RBXScriptSignal"
        v37 = { [3] = 1, [1] = u34[5][1] }
        v37[2] = v37
        if v39 <= v40 then
            u34[1][1](v42)
        else
            v38 = { [3] = 1, [1] = v38 }
            v38[2] = v38
            v36 = { [3] = 1, [1] = v36 }
            v36[2] = v36
            v41 = u34[2][1]
            v42 = u33:signal_connect_wrapper({ u34[4], v37, u34[1], v38, u34[7], u34[6], v36, u34[8], u34[2] })
            v39 = 1
            v40 = 99
            v41, v42 = v41(v42)
            if not v41 then
                if v42 then
                    u34[1][1](v42)
                else
                    u34[1][1]("Unknown.")
                end
            end
            while true do
                if v39 <= v40 then
                    break
                end
            end
            v36 = "function"
            v37 = { [3] = 1, [1] = u34[5][1] }
            v37[2] = v37
            v38 = { [3] = 1, [1] = "GetPropertyChangedSignal" }
            v38[2] = v38
            v36 = { [3] = 1, [1] = v36 }
            v36[2] = v36
            v41 = u34[2][1]
            v42 = u33:signal_connect_wrapper({ u34[4], v37, u34[1], v38, u34[7], u34[6], v36, u34[8], u34[2] })
            v41, v42 = v41(v42)
            if not v41 then
                if v42 then
                    u34[1][1](v42)
                else
                    u34[1][1]("Unknown.")
                end
            end
        end
        return
    end
end
env.clear_game_marker = function(u50, u51)
    -- env.clear_game_marker  (original key: r)
    -- kind: closure_builder
    -- Clears a marker field on the game object.
    return function()
        u51[1][1]["____"] = nil
    end
end
env.base85_block_decoder = function(u52, u53)
    -- env.base85_block_decoder  (original key: Uc)
    -- kind: string_decode
    -- Decodes 5-character blocks base85-style back into 4 raw bytes.
    return function(p54)
        local v56, v57
        v56 = 0
        for v57 = 1, 5, 1 do
            local v67 = p54.sub(p54, v57, v57)
            local v68 = v56 * 85 + ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"):find(v67, 1, true)
            v56 = v68 - 1
        end
        local v60 = u53[1][1]
        local v61 = u53[3][1](v56, 24)
        local v62 = u53[2][1](u53[3][1](v56, 16), 255)
        local v63 = u53[2][1](u53[3][1](v56, 8), 255)
        return v60(v61, v62, v63, u53[2][1](v56, 255))
    end
end
env.consume_flag = function(p69, u70)
    -- env.consume_flag  (original key: rc)
    -- kind: wrapper
    -- Reads and consumes a flag/value from a bundled table.
    return function()
        -- flag writer: stores false and returns it (consume/reset pattern)
        u70[1][1] = false
        return u70[1][1]
    end
end
env.memo_composite_kd = function(p72, p73, p74, p75, p76)
    -- env.memo_composite_kd  (original key: Pd)
    -- kind: bitop
    -- Memoised bor(x,sub(bxor(y,30674),bxor(z,30517))) over cache Kd; MBA-obfuscated.
    p72.memo_cache_kd[p76] = -p72.bit_bxor(30674, p74) + (2 * p72.bit_bnot(p72.bit_band(p72.bit_bnot(p72.bit_bxor(30674, p74) - p72.bit_bxor(30517, p75)), p72.bit_bnot(p73))) + p72.bit_bxor(30674, p74) + -p72.bit_bor(p72.bit_bxor(30674, p74) - p72.bit_bxor(30517, p75), p73))
    return p72.memo_cache_kd[p76]
end
env.memo_bxor_key_kd = function(p77, p78, p79, p80)
    -- env.memo_bxor_key_kd  (original key: Nd)
    -- kind: bitop
    -- Memoised bxor(x,y,32049) over cache Kd; constant-key XOR variant.
    p77.memo_cache_kd[p80] = -2 * p79 + 2 * p77.bit_bor(p77.bit_bxor(32049, p78), p79) + p79 + -p77.bit_bxor(32049, p78)
    return p77.memo_cache_kd[p80]
end
env.bait_call_undetected = function(u81, u82)
    -- env.bait_call_undetected  (original key: Hc)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u82[1][1]("Hello why is my anticheat undetected? [0x67]")
    end
end
env.anti_kick_guard = function(u86, u87)
    -- env.anti_kick_guard  (original key: I)
    -- kind: closure_builder
    -- Guards against kick tampering / re-kick logic.
    -- u87[6][1] ~ Roblox Player (used via Kick)
    return function()
        local function probe_kick_lower_mixed_case()
            local v1594 = u87[6][1]
            v1594["kiCk"](v1594, "test")
        end
        local function probe_kick_wrong_receiver()
            local v770 = workspace
            v770.Kick(v770, u87[6][1], "test")
        end
        local function probe_kick_mixed_case_call()
            local v1289 = nil
            v1289 = u87[6][1]["KICk"]
            return v1289()
        end
        local function probe_kick_nil_return()
            local v948 = nil
            v948 = u87[6][1]["Kick"]
            return v948() == nil
        end
        local function probe_kick_bad_argument()
            local v1233 = u87[6][1]
            v1233.Kick(v1233, true + "hi")
        end
        local function probe_kick_mixed_case()
            local v1336 = u87[6][1]
            return v1336.KICk(v1336)
        end
        local state = 138
        local v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106
        -- de-flattened dispatcher: 45 states (9, 11, 13, 14, 28, 33, 35, 47, 52, 72, 73, 75, 78, 88, 90, 94, 98, 109, 115, 119, 123, 125, 128, 133, 136, 138, 142, 146, 151, 154, 157, 165, 166, 177, 191, 194, 195, 196, 199, 221, 223, 227, 231, 248, 251)
        -- genuine detection loop (not a linear chain); entry state 138
        -- firing order (state -> successor; | = runtime branch):
        --   9->88|33, 11->231, 13->72, 14->94, 28->165, 33->9, 35->109|47, 47->13
        --   52->136|227, 72->33|88, 73->88|221, 75->98, 78->ret, 88->14|196, 90->199|151, 94->14
        --   98->75, 109->154, 115->177|78, 119->28, 123->157, 125->195, 128->227, 133->11
        --   136->191, 138->194, 142->221|90, 146->251, 151->146|52, 154->109, 157->119|248, 165->98|35
        --   166->142, 177->133, 191->136|14, 194->128, 195->125, 196->125|248, 199->223, 221->73
        --   223->119|199, 227->115, 231->123, 248->166, 251->146
        -- loop back-edge(s): 75->98, 154->109, 94->14, 195->125, 73->88, 73->221, 223->119, 223->199, 251->146, 191->136, 52->227, 9->33; return state(s): 78
        while true do
            if state == 9 then
                v90(v91, v92)
                if v95 < v96 then
                    state = 88
                else
                    state = 33
                end
            elseif state == 11 then
                v93, v94 = v93(v94)
                state = 231
                v89 = u87[1][1]
            elseif state == 13 then
                v92 = v91(v92)
                state = 72
                v91 = v92.find
                v98 = "Expected ':' not '.' calling member function Kick"
            elseif state == 14 then
                state = 94
                v90 = Instance["new"]
                v92 = workspace
                v91 = "Part"
            elseif state == 28 then
                state = 165
                v105, v106 = v105(v106)
                v102 = probe_kick_mixed_case
                v101 = u87[1][1]
            elseif state == 33 then
                state = 9
                v91 = "Part"
                v92 = workspace
                v90 = Instance["new"]
            elseif state == 35 then
                v90 = true
                if v93 == v90 then
                    state = 109
                else
                    state = 47
                end
            elseif state == 47 then
                state = 13
                v91 = tostring
                v92 = v94
            elseif state == 52 then
                if v101 then
                    state = 136
                else
                    state = 227
                end
                v95 = 10
                v96 = 96
            elseif state == 72 then
                v91 = v91(v92, v98)
                v90 = not v91
                if v90 then
                    state = 33
                else
                    state = 88
                end
            elseif state == 73 then
                v90(v91, v92)
                if v95 <= v96 then
                    state = 88
                else
                    state = 221
                end
            elseif state == 75 then
                state = 98
                v90(v91, v92)
            elseif state == 78 then
                return
            elseif state == 88 then
                v90 = true
                if v94 == v90 then
                    state = 14
                else
                    state = 196
                end
                v95 = 93
                v96 = 91
            elseif state == 90 then
                if v103 then
                    state = 199
                else
                    state = 151
                end
                v95 = 235
                v96 = 60
            elseif state == 94 then
                state = 14
                v90(v91, v92)
            elseif state == 98 then
                state = 75
                v90 = Instance["new"]
                v91 = "Part"
                v92 = workspace
            elseif state == 109 then
                v91 = "Part"
                v92 = workspace
                state = 154
                v90 = Instance["new"]
            elseif state == 115 then
                v99 = v99()
                if v99 then
                    state = 177
                else
                    state = 78
                end
            elseif state == 119 then
                state = 28
                v95 = 240
                v96 = 213
            elseif state == 123 then
                v89, v97 = v89(v97)
                state = 157
                v103 = u87[1][1]
                v104 = probe_kick_bad_argument
            elseif state == 125 then
                state = 195
                v92 = workspace
                v91 = "Part"
                v90 = Instance["new"]
            elseif state == 128 then
                state = 227
                v99(v100, v93)
            elseif state == 133 then
                state = 11
                v99, v100 = v99(v100)
                v94 = probe_kick_nil_return
                v93 = u87[1][1]
            elseif state == 136 then
                state = 191
                v90 = Instance["new"]
                v91 = "Part"
                v92 = workspace
            elseif state == 138 then
                state = 194
                v100 = u87[3][1]
                v94 = "LeAntiKick"
                v99 = table["insert"]
                v93 = u87[2][1]
            elseif state == 142 then
                v91 = v91(v92, v98)
                v90 = not v91
                if v90 then
                    state = 221
                else
                    state = 90
                end
            elseif state == 146 then
                state = 251
                v92 = workspace
                v90 = Instance["new"]
                v91 = "Part"
            elseif state == 151 then
                if v105 then
                    state = 146
                else
                    state = 52
                end
            elseif state == 154 then
                state = 109
                v90(v91, v92)
            elseif state == 157 then
                v103, v104 = v103(v104)
                v105 = u87[1][1]
                v106 = probe_kick_mixed_case_call
                if v96 <= v95 then
                    state = 119
                else
                    state = 248
                end
            elseif state == 165 then
                v101, v102 = v101(v102)
                if v99 then
                    state = 98
                else
                    state = 35
                end
            elseif state == 166 then
                state = 142
                v92 = v91(v92)
                v98 = "kiCk is not a valid member"
                v91 = v92.find
            elseif state == 177 then
                v100 = probe_kick_wrong_receiver
                state = 133
                v99 = u87[1][1]
            elseif state == 191 then
                v90(v91, v92)
                if v95 <= v96 then
                    state = 136
                else
                    state = 14
                end
            elseif state == 194 then
                state = 128
                v93 = v93(v94)
            elseif state == 195 then
                state = 125
                v90(v91, v92)
            elseif state == 196 then
                if v89 then
                    state = 125
                else
                    state = 248
                end
            elseif state == 199 then
                state = 223
                v92 = workspace
                v90 = Instance["new"]
                v91 = "Part"
            elseif state == 221 then
                state = 73
                v92 = workspace
                v90 = Instance["new"]
                v91 = "Part"
            elseif state == 223 then
                v90(v91, v92)
                if v95 < v96 then
                    state = 119
                else
                    state = 199
                end
            elseif state == 227 then
                v100 = u87[4][1]
                state = 115
                v99 = v100["wait"]
                v95 = 242
                v96 = 122
            elseif state == 231 then
                state = 123
                v97 = probe_kick_lower_mixed_case
            elseif state == 248 then
                state = 166
                v91 = tostring
                v92 = v97
            elseif state == 251 then
                state = 146
                v90(v91, v92)
            end
        end
    end
end
env.memo_mul_bor_yd = function(p112, p113, p114, p115, p116)
    -- env.memo_mul_bor_yd  (original key: Ad)
    -- kind: bitop
    -- Memoised mul(x,bor(y,z)) over cache yd; MBA-obfuscated.
    p112.memo_cache_yd[p116] = p112.bit_band(p112.bit_band(p112.bit_bnot(p113), p112.bit_bor(p114, p115)), p114) * p112.bit_band(p112.bit_bnot(p112.bit_bor(p114, p115)), p113) + (p115 + (2 * p112.bit_bor(p113, p114) + -(p112.bit_band(p112.bit_band(p112.bit_bnot(p113), p112.bit_bor(p114, p115)), p114) * p112.bit_band(p112.bit_bnot(p112.bit_bor(p114, p115)), p113))) + -p113) + -2 * p112.bit_bxor(p112.bit_band(p114, p115), p112.bit_bnot(p114)) + -2 * p114 + p112.bit_bxor(p112.bit_bnot(p114), p115) + p112.bit_band(p112.bit_bnot(p112.bit_bor(p114, p115)), p113) * p112.bit_band(p112.bit_bnot(p113), p112.bit_bor(p114, p115)) + p112.bit_bxor(p112.bit_bnot(p113), p114) + p112.bit_band(p112.bit_bor(p114, p115), p113) * p112.bit_bor(p112.bit_bor(p114, p115), p113)
    return p112.memo_cache_yd[p116]
end
env.hookfunction_table_check = function(u117, u118)
    -- env.hookfunction_table_check  (original key: Mb)
    -- kind: closure_builder
    -- Detects hookfunction by inspecting table/function identity.
    return function(p119, p120, p121)
        local v124, v126, v127, v128, v129, v130, v131, v132, v133
        for v126 = 1, 8, 1 do
            v130 = u118[3][1]
            v131 = u118[1][1]
            v124 = v126
            v133 = 102
            v132 = 93
            v131, v130 = v131(v130, v124)
            v124 = v131
            if v131 then
                v127 = u118[2][1]
                v128 = v130
                v127 = v127(v128)
                v128 = "table"
                v124 = v127 == v128
                if v132 <= v133 then
                    if v124 then
                        v127 = rawget
                        v129 = "hookfunction"
                        v128 = v130
                        v127 = v127(v128, v129)
                        v128 = nil
                        v124 = v127 ~= v128
                    end
                    if v124 then
                        v124 = true
                        u118[4][1] = v124
                        break
                    end
                else
                    break
                end
            else
                if v124 then
                    v127 = rawget
                    v129 = "hookfunction"
                    v128 = v130
                    v127 = v127(v128, v129)
                    v128 = nil
                    v124 = v127 ~= v128
                end
                if v124 then
                    v124 = true
                    u118[4][1] = v124
                    break
                end
            end
        end
        rawset(p119, p120, p121)
        return
    end
end
env.get_name_property = function(u134, u135)
    -- env.get_name_property  (original key: ob)
    -- kind: closure_builder
    -- Reads the Name property of a bundled instance.
    -- u135[1][1] ~ Roblox Player (used via Name)
    return function()
        return u135[1][1]["Name"]
    end
end
env.bit_band = bit32.band
env.debug_env_check = function(u136, u137)
    -- env.debug_env_check  (original key: O)
    -- kind: closure_builder
    -- Checks debug environment for tampering.
    return function(p138)
        local v140, v141, v142, v143, v144, v145, v146
        p138 = { [3] = 1, [1] = p138 }
        p138[2] = p138
        v142 = p138[1]
        v141 = u137[1][1]
        v141 = v141(v142)
        if not v141 then
            u137[3][1]("Wrong, next. [0x30]")
            v141 = p138[1]
            v140 = u137[2][1]["info"]
            v142 = "l"
            v140 = v140(v141, v142)
            if v140 ~= -1 then
                u137[3][1]("Number. no [0x12F]")
                v141 = u137[4][1]
                v142 = u136:sandbox_setfenv({ p138 })
                v141, v142 = v141(v142)
                if v141 then
                    u137[3][1]("Fail. [0x99A]")
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                else
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                end
            else
                v141 = u137[4][1]
                v142 = u136:sandbox_setfenv({ p138 })
                v141, v142 = v141(v142)
                if v141 then
                    u137[3][1]("Fail. [0x99A]")
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                else
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                end
            end
        else
            v141 = p138[1]
            v140 = u137[2][1]["info"]
            v142 = "l"
            v140 = v140(v141, v142)
            if v140 ~= -1 then
                u137[3][1]("Number. no [0x12F]")
                v141 = u137[4][1]
                v142 = u136:sandbox_setfenv({ p138 })
                v141, v142 = v141(v142)
                if v141 then
                    u137[3][1]("Fail. [0x99A]")
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                else
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                end
            else
                v141 = u137[4][1]
                v142 = u136:sandbox_setfenv({ p138 })
                v141, v142 = v141(v142)
                if v141 then
                    u137[3][1]("Fail. [0x99A]")
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                else
                    v144 = tostring
                    v145 = v142
                    v145 = v144(v145)
                    v146 = "cannot change environment"
                    v144 = v145.find
                    v144 = v144(v145, v146)
                    if not v144 then
                        u137[3][1]("Fail. [0x33F]")
                        return true
                    else
                        return true
                    end
                end
            end
        end
    end
end
env.hookfunction_newindex_check = function(u147, u148)
    -- env.hookfunction_newindex_check  (original key: nb)
    -- kind: closure_builder
    -- Detects hookfunction via __newindex behaviour.
    return function(...)
        local v150, v151, v152, v153, v154, v155, v156, v157, v158, v159
        v159 = u147.newindex_trigger_setup
        v158 = u148[1][1]
        v158, v159 = v158(v159)
        v153 = u148[1][1]
        v152 = u147.trip_invalid_compare
        v153, v152 = v153(v152)
        if v158 then
            u148[2][1]("Hookfunction [0x1]")
            v157 = 230
            v156 = 26
            if v153 then
                u148[2][1]("Hookfunction [0x2]")
                v151 = tostring
                v154 = v159
                v154 = v151(v154)
                v155 = "'__newindex' chain too long; possible loop"
                v151 = v154.find
                v151 = v151(v154, v155)
                if not v151 then
                    u148[2][1]("Hookfunction [0x3]")
                    if v156 < v157 then
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u148[2][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    v151 = tostring
                    v154 = v152
                    v154 = v151(v154)
                    v151 = v154.find
                    v155 = "attempt to compare number < table"
                    v151 = v151(v154, v155)
                    if not v151 then
                        u148[2][1]("Hookfunction [0x4]")
                        return
                    else
                        return
                    end
                end
            else
                v151 = tostring
                v154 = v159
                v154 = v151(v154)
                v155 = "'__newindex' chain too long; possible loop"
                v151 = v154.find
                v151 = v151(v154, v155)
                if not v151 then
                    u148[2][1]("Hookfunction [0x3]")
                    if v156 < v157 then
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u148[2][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    v151 = tostring
                    v154 = v152
                    v154 = v151(v154)
                    v151 = v154.find
                    v155 = "attempt to compare number < table"
                    v151 = v151(v154, v155)
                    if not v151 then
                        u148[2][1]("Hookfunction [0x4]")
                        return
                    else
                        return
                    end
                end
            end
        else
            v157 = 230
            v156 = 26
            if v153 then
                u148[2][1]("Hookfunction [0x2]")
                v151 = tostring
                v154 = v159
                v154 = v151(v154)
                v155 = "'__newindex' chain too long; possible loop"
                v151 = v154.find
                v151 = v151(v154, v155)
                if not v151 then
                    u148[2][1]("Hookfunction [0x3]")
                    if v156 < v157 then
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u148[2][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    v151 = tostring
                    v154 = v152
                    v154 = v151(v154)
                    v151 = v154.find
                    v155 = "attempt to compare number < table"
                    v151 = v151(v154, v155)
                    if not v151 then
                        u148[2][1]("Hookfunction [0x4]")
                        return
                    else
                        return
                    end
                end
            else
                v151 = tostring
                v154 = v159
                v154 = v151(v154)
                v155 = "'__newindex' chain too long; possible loop"
                v151 = v154.find
                v151 = v151(v154, v155)
                if not v151 then
                    u148[2][1]("Hookfunction [0x3]")
                    if v156 < v157 then
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u148[2][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    v151 = tostring
                    v154 = v152
                    v154 = v151(v154)
                    v151 = v154.find
                    v155 = "attempt to compare number < table"
                    v151 = v151(v154, v155)
                    if not v151 then
                        u148[2][1]("Hookfunction [0x4]")
                        return
                    else
                        return
                    end
                end
            end
        end
    end
end
env.memo_sub_yd = function(p160, p161, p162, p163)
    -- env.memo_sub_yd  (original key: Dd)
    -- kind: bitop
    -- Memoised subtraction over cache yd; MBA-obfuscated formula.
    p160.memo_cache_yd[p163] = -p160.bit_bnot(p161) + (p160.bit_bnot(p162) + -p162) + p162
    return p160.memo_cache_yd[p163]
end
env.sandbox_setfenv = function(u164, u165)
    -- env.sandbox_setfenv  (original key: xc)
    -- kind: closure_builder
    -- Builder applying setfenv to sandbox/redirect a function environment.
    return function()
        local v169 = {}
        setfenv(u165[1][1], v169)
    end
end
env.environment_integrity_check = function(u170, u171)
    -- env.environment_integrity_check  (original key: z)
    -- kind: closure_builder
    -- Checks environment/global integrity for tampering.
    -- u171[5][1] ~ table (used via insert)
    return function()
        local v173, v174, v175, v176
        v173 = u171[3][1]
        v176 = u171[5][1]["insert"]
        v174 = u171[14][1]
        v175 = "AntiPookie"
        v174 = v174(v175)
        v176(v173, v174)
        while true do
            v176 = u171[4][1]
            v176 = { [3] = 1, [1] = v176() }
            v176[2] = v176
            v173 = u171[1][1]
            v174 = u170:call_marker_method_5({ u171[22] })
            v175 = u170:generic_for_iterator({ u171[24], v176, u171[4], u171[20] })
            if 80 < 104 then
                break
            end
        end
        v173(v174, v175)
        local v179 = u171[19][1]
        v174 = u170:metamethod_hook_detection({
            u171[7],
            u171[6],
            u171[13],
            u171[20],
            u171[21],
            u171[18],
            u171[11],
            u171[4],
            u171[10],
            u171[23],
            u171[2],
            u171[15],
            u171[17],
            u171[22],
            u171[9],
            u171[1],
            u171[24],
            u171[16],
            u171[8],
            u171[19],
            u171[12],
        })
        v179["spawn"](v174)
        return
    end
end
env.get_http_get_method = function(u181, u182)
    -- env.get_http_get_method  (original key: sb)
    -- kind: closure_builder
    -- Resolves the HttpGet method from a bundled service.
    -- u182[1][1] ~ Roblox HttpService (used via HttpGet)
    return function()
        return u182[1][1]["HttpGet"]
    end
end
env.memo_add_sub_yd = function(p183, p184, p185, p186, p187)
    -- env.memo_add_sub_yd  (original key: Cd)
    -- kind: bitop
    -- Memoised add(x,sub(y,z)) over cache yd; MBA-obfuscated.
    p183.memo_cache_yd[p187] = -p186 + p185 + p184
    return p183.memo_cache_yd[p187]
end
env.bit_bnot = bit32.bnot
env.bait_call_zb = function(u188, u189)
    -- env.bait_call_zb  (original key: zb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait argument (tripwire probe).
    return function()
        u189[1][1]("Jews")
    end
end
env.remote_metatable_bait = function(u193, u194)
    -- env.remote_metatable_bait  (original key: w)
    -- kind: closure_builder
    -- Metatable bait targeting remote objects.
    -- u194[4][1] ~ task (used via spawn, wait)
    return function()
        local function probe_boot_remote_fire()
            local v1558, v1559, v1561
            v1559 = "boot"
            v1558 = u194[1][1]
            v1561 = v1558.WaitForChild
            v1559 = v1561(v1558, v1559)
            v1561 = v1559
            v1559.FireServer(v1559, u194[3][1])
        end
        local state = 90
        local v196 = nil
        local function probe_invoke_on_remote_event()
            local v466, v467, v468
            v466 = v196[1]["InvokeServer"]
            v467 = Instance["new"]
            v468 = "RemoteEvent"
            v467 = v467(v468)
            v466(v467, "TEST")
            return
        end
        local v197, v198, v199, v200, v201, v202
        local function probe_fire_lowercase()
            local v1446 = v202[1]
            v1446["fireserver"](v1446, "test")
        end
        local function probe_fire_on_remote_function()
            local v1434, v1435, v1436
            v1434 = v202[1]["FireServer"]
            v1436 = "RemoteFunction"
            v1435 = Instance["new"]
            v1435 = v1435(v1436)
            v1434(v1435, "test")
            return
        end
        local function probe_fire_mixed_case()
            local v836 = v202[1]
            v836.FireSERVER(v836, nil)
        end
        local v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214
        -- de-flattened dispatcher: 37 states (2, 8, 9, 12, 27, 30, 31, 38, 41, 46, 65, 68, 81, 84, 85, 90, 91, 110, 113, 116, 140, 141, 145, 154, 157, 159, 168, 177, 202, 206, 213, 221, 232, 242, 249, 253, 254)
        -- genuine detection loop (not a linear chain); entry state 90
        -- firing order (state -> successor; | = runtime branch):
        --   2->116, 8->242, 9->85|113, 12->68, 27->168, 30->31|65, 31->249, 38->232
        --   41->27|221, 46->85|177, 65->221|206, 68->253, 81->12, 84->206, 85->145|2, 90->154
        --   91->159, 110->177|140, 113->30, 116->91, 140->ret, 141->202, 145->157, 154->8
        --   157->2|27, 159->110, 168->213, 177->81, 202->159, 206->254|85, 213->141, 221->84
        --   232->9, 242->41, 249->65, 253->38, 254->46
        -- loop back-edge(s): 91->159, 157->27, 46->177; return state(s): 140
        while true do
            if state == 2 then
                state = 116
                v199 = v202[1]
                v198 = v202[1].FireServer
                v200 = v212
                v201 = true
            elseif state == 8 then
                state = 242
                v212(v197, v205)
            elseif state == 9 then
                v208 = v208(v206)
                if v213 <= v214 then
                    state = 85
                else
                    state = 113
                end
            elseif state == 12 then
                state = 68
                v209 = "RemoteFunction"
                v196 = Instance["new"]
            elseif state == 27 then
                local v220 = u194[7][1]
                v205 = setmetatable
                v196 = { ["__index"] = v220 }
                local v221 = "__newindex"
                state = 168
                v196[v221] = v220
                v212 = v197
                v197 = v220
                v202 = v212
                local v222 = v212
                v212 = v202
                v222 = v202
                v202 = v212
            elseif state == 30 then
                v206 = v206(v198)
                if v207 then
                    state = 31
                else
                    state = 65
                end
            elseif state == 31 then
                state = 249
                v198 = u194[7][1]
                v199 = "i love :lower()"
            elseif state == 38 then
                state = 232
                v209 = v209(v207)
                v207 = u194[6][1]
                v208 = probe_fire_mixed_case
            elseif state == 41 then
                v212(v197)
                v197 = {}
                v205 = 67
                v197["bait"] = 67
                if v205 < v203 then
                    state = 27
                else
                    state = 221
                end
            elseif state == 46 then
                v198(v199)
                if v210 < v211 then
                    state = 85
                else
                    state = 177
                end
            elseif state == 65 then
                if v208 then
                    state = 221
                else
                    state = 206
                end
            elseif state == 68 then
                v196 = { [3] = 1, [1] = v196(v209) }
                v196[2] = v196
                state = 253
                v207 = probe_invoke_on_remote_event
                v209 = u194[6][1]
            elseif state == 81 then
                state = 12
                v202 = { [3] = 1, [1] = v202(v196) }
                v202[2] = v202
            elseif state == 84 then
                state = 206
                v198(v199)
            elseif state == 85 then
                if v209 then
                    state = 145
                else
                    state = 2
                end
            elseif state == 90 then
                state = 154
                v205 = u194[2][1]
                v212 = table["insert"]
                v197 = u194[3][1]
                v202 = "Im finished"
                v210 = 138
                v211 = 154
                v203 = 227
            elseif state == 91 then
                state = 159
                v198(v199)
            elseif state == 110 then
                v202 = v202(v196)
                if v202 then
                    state = 177
                else
                    state = 140
                end
            elseif state == 113 then
                v198 = probe_fire_on_remote_function
                state = 30
                v206 = u194[6][1]
            elseif state == 116 then
                v198(v199, v200, v201)
                v198 = v202[1].Destroy
                state = 91
                v199 = v202[1]
            elseif state == 140 then
                return
            elseif state == 141 then
                local v215 = "__len"
                state = 202
                v196[v215] = v197
                v196["__iter"] = v197
            elseif state == 145 then
                v199 = "noob"
                state = 157
                v198 = u194[7][1]
            elseif state == 154 then
                state = 8
                v205 = v205(v202)
            elseif state == 157 then
                v198(v199)
                if v203 <= v204 then
                    state = 2
                else
                    state = 27
                end
            elseif state == 159 then
                state = 110
                v202 = u194[4][1]["wait"]
                v196 = 10
            elseif state == 168 then
                local v216 = "__call"
                state = 213
                v196[v216] = v197
                v196["__concat"] = v197
                v196["__unm"] = v197
                v196["__add"] = v197
                v196["__sub"] = v197
                v196["__mul"] = v197
                v196["__div"] = v197
            elseif state == 177 then
                state = 81
                v205 = v205 + 1
                v196 = "RemoteEvent"
                v202 = Instance["new"]
            elseif state == 202 then
                v205(v202, v196)
                state = 159
                v205 = 0
            elseif state == 206 then
                if v206 then
                    state = 254
                else
                    state = 85
                end
            elseif state == 213 then
                local v217 = "__idiv"
                state = 141
                v196[v217] = v197
                v196["__mod"] = v197
                v196["__pow"] = v197
                v196["__tostring"] = v197
                v196["__eq"] = v197
                v196["__lt"] = v197
                v196["__le"] = v197
                v203 = 36
                v204 = 205
            elseif state == 221 then
                state = 84
                v199 = "imagine :lower() in the big 26"
                v198 = u194[7][1]
            elseif state == 232 then
                v207 = v207(v208)
                v206 = probe_fire_lowercase
                state = 9
                v208 = u194[6][1]
            elseif state == 242 then
                state = 41
                v197 = probe_boot_remote_fire
                v212 = u194[4][1]["spawn"]
                v214 = 123
                v213 = 169
            elseif state == 249 then
                state = 65
                v198(v199)
            elseif state == 253 then
                state = 38
            elseif state == 254 then
                state = 46
                v199 = "nice remotespy LOL"
                v198 = u194[7][1]
            end
        end
    end
end
env.getrenv_integrity_check = function(u224, u225)
    -- env.getrenv_integrity_check  (original key: gb)
    -- kind: closure_builder
    -- Checks the Roblox global environment (getrenv) integrity.
    return function(...)
        local v227, v228, v229, v230, v231, v232, v233, v235
        v227 = u225[5][1]
        v228 = u225[2][1]
        v230 = u225[3][1]["info"]
        v231 = v228["running"]
        v232 = 185
        v231 = v231()
        v228 = 0
        v235 = 33
        v229 = "f"
        v230 = u224.box_values(v230(v231, v228, v229))
        v227 = v227(u224.unbox_values(v230))
        v230 = u225[5][1]
        v228 = u225[3][1]
        v231 = v228["info"]
        v229 = u225[4][1]
        local v236 = u224.noop_kb
        v228 = v229["spawn"]
        v229 = v236
        v228 = v228(v229)
        v229 = 0
        v233 = "f"
        v231 = u224.box_values(v231(v228, v229, v233))
        v230 = v230(u224.unbox_values(v231))
        if v232 <= v229 then
            v232 = 92
            if v231 ~= v227 then
                u225[1][1]("Mismatch #3 mkay?")
            end
            if v227["getrenv"] then
                u225[1][1](11)
            end
            if v230["getrenv"] then
                v229 = 21
                u225[1][1](v229)
                if v232 < v229 then
                    u225[1][1](32)
                else
                    if v231["getrenv"] then
                        u225[1][1](32)
                    end
                end
            else
                if v231["getrenv"] then
                    u225[1][1](32)
                end
            end
        else
            v231 = u225[5][1]
            v229 = assert
            v228 = u225[3][1]["info"]
            v233 = "f"
            v228 = u224.box_values(v228(v229, v233))
            v231 = v231(u224.unbox_values(v228))
            if v227 ~= v230 then
                u225[1][1]("Mismatch #1 mkay? ")
                if 198 < v235 then
                    u225[1][1]("Mismatch #3 mkay?")
                    if v227["getrenv"] then
                        u225[1][1](11)
                    end
                    if v230["getrenv"] then
                        v229 = 21
                        u225[1][1](v229)
                        if v232 < v229 then
                            u225[1][1](32)
                        else
                            if v231["getrenv"] then
                                u225[1][1](32)
                            end
                        end
                    else
                        if v231["getrenv"] then
                            u225[1][1](32)
                        end
                    end
                else
                    v235 = 190
                    v232 = 8
                    if v230 ~= v231 then
                        u225[1][1]("Mismatch #2 mkay?")
                        if v235 <= v232 then

                        else
                            v232 = 92
                            if v231 ~= v227 then
                                u225[1][1]("Mismatch #3 mkay?")
                            end
                            if v227["getrenv"] then
                                u225[1][1](11)
                            end
                            if v230["getrenv"] then
                                v229 = 21
                                u225[1][1](v229)
                                if v232 < v229 then
                                    u225[1][1](32)
                                else
                                    if v231["getrenv"] then
                                        u225[1][1](32)
                                    end
                                end
                            else
                                if v231["getrenv"] then
                                    u225[1][1](32)
                                end
                            end
                        end
                    else
                        v232 = 92
                        if v231 ~= v227 then
                            u225[1][1]("Mismatch #3 mkay?")
                        end
                        if v227["getrenv"] then
                            u225[1][1](11)
                        end
                        if v230["getrenv"] then
                            v229 = 21
                            u225[1][1](v229)
                            if v232 < v229 then
                                u225[1][1](32)
                            else
                                if v231["getrenv"] then
                                    u225[1][1](32)
                                end
                            end
                        else
                            if v231["getrenv"] then
                                u225[1][1](32)
                            end
                        end
                    end
                end
            else
                v235 = 190
                v232 = 8
                if v230 ~= v231 then
                    u225[1][1]("Mismatch #2 mkay?")
                    if v235 <= v232 then

                    else
                        v232 = 92
                        if v231 ~= v227 then
                            u225[1][1]("Mismatch #3 mkay?")
                        end
                        if v227["getrenv"] then
                            u225[1][1](11)
                        end
                        if v230["getrenv"] then
                            v229 = 21
                            u225[1][1](v229)
                            if v232 < v229 then
                                u225[1][1](32)
                            else
                                if v231["getrenv"] then
                                    u225[1][1](32)
                                end
                            end
                        else
                            if v231["getrenv"] then
                                u225[1][1](32)
                            end
                        end
                    end
                else
                    v232 = 92
                    if v231 ~= v227 then
                        u225[1][1]("Mismatch #3 mkay?")
                    end
                    if v227["getrenv"] then
                        u225[1][1](11)
                    end
                    if v230["getrenv"] then
                        v229 = 21
                        u225[1][1](v229)
                        if v232 < v229 then
                            u225[1][1](32)
                        else
                            if v231["getrenv"] then
                                u225[1][1](32)
                            end
                        end
                    else
                        if v231["getrenv"] then
                            u225[1][1](32)
                        end
                    end
                end
            end
        end
        return
    end
end
env.bait_call_southlarp = function(u239, u240)
    -- env.bait_call_southlarp  (original key: Ab)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u240[1][1]("ImGoingDownToSouthLarp")
    end
end
env.idle_spawn_loop = function(u244, u245)
    -- env.idle_spawn_loop  (original key: V)
    -- kind: closure_builder
    -- Spawn loop performing periodic idle checks.
    -- u245[5][1] ~ table (used via insert)
    -- u245[4][1] ~ task (used via spawn)
    return function()
        local v247, v248, v249, v250, v251, v252
        while true do
            v251 = u245[14][1]
            v248 = u245[3][1]
            v247 = u245[5][1]["insert"]
            v252 = "ngl imma take a nap lmk"
            v249 = 169
            v250 = 166
            v251 = v251(v252)
            v247(v248, v251)
            v247 = u245[4][1]["spawn"]
            v248 = u244:main_ac_actor_detection({ u245[1], u245[16], u245[12], u245[8], u245[15], u245[7], u245[6], u245[13], u245[9], u245[2] })
            v247(v248)
            v248 = u245[4][1]
            v247 = v248["spawn"]
            if v249 <= v250 then

            else
                break
            end
        end
        v248 = u244:localscript_spawn_check({ u245[8], u245[11], u245[15], u245[10], u245[4] })
        v247(v248)
        return
    end
end
env.memo_cache_kd = {}
env.mouse_input_check = function(u253, u254)
    -- env.mouse_input_check  (original key: jc)
    -- kind: closure_builder
    -- Checks mouse/input state for anomalies.
    return function(p255, p256)
        local v258, v259, v260, v261, v262, v263, v264, v265, v266, v267, v268
        if p255["UserInputType"] ~= Enum["UserInputType"]["MouseButton1"] then
            return
        else
            v267 = u254[5][1]
            v258 = u253:dev_console_visible_check({ u254[3], u254[2] })
            v267(v258)
            if u254[3][1] then
                return
            else
                if u254[4][1] then
                    return
                else
                    v258 = u254[1][1]
                    v267 = v258.GetMouseLocation
                    v267 = v267(v258)
                    v259 = u254[9][1]
                    v258 = u254[10][1]
                    local v269, v270, v271 = v258(v259)
                    local v272
                    v258, v259, v272 = u253.generic_iterator(v269, v270, v271)
                    v260, v266 = v258(v259, v272)
                    if v260 == nil then

                    else
                        while true do
                            v266 = { [3] = 1, [1] = v266 }
                            v266[2] = v266
                            v268 = v266[1]["Button"]
                            v261 = v268["Visible"]
                            v265 = 247
                            v264 = 53
                            if v261 then
                                v261 = u254[8][1]
                                v263 = v267
                                v262 = v268
                                v261 = v261(v262, v263)
                                if v264 < v265 then
                                    if v261 then
                                        break
                                    else
                                        v260, v266 = v258(v259, v260)
                                        if v260 == nil then
                                            return
                                        end
                                    end
                                else
                                    v260, v266 = v258(v259, v260)
                                    if v260 == nil then
                                        return
                                    end
                                end
                            else
                                if v261 then
                                    break
                                else
                                    v260, v266 = v258(v259, v260)
                                    if v260 == nil then
                                        return
                                    end
                                end
                            end
                        end
                        local v273 = u254[11][1]
                        u254[4][1] = true
                        v262 = u253:clicked_object_check({ u254[4], u254[7], v266, u254[6], u254[11] })
                        v273["defer"](v262)
                    end
                    return
                end
            end
        end
    end
end
env.larp_enable_toggle = function(u274, u275)
    -- env.larp_enable_toggle  (original key: R)
    -- kind: closure_builder
    -- Toggles a larp/bait enable flag.
    -- u275[1][1] ~ Roblox Instance (used via Enabled)
    return function()
        local v277, v278, v279, v280
        if not u275[1][1]["Enabled"] then
            v279 = 149
            v280 = 105
            u275[2][1]("larp #2")
            if v279 <= v280 then
                u275[2][1]("larp #3")
                return
            else
                if u275[1][1]["Disabled"] then
                    u275[2][1]("larp #3")
                    return
                else
                    return
                end
            end
        else
            v279 = 149
            v280 = 105
            if u275[1][1]["Disabled"] then
                u275[2][1]("larp #3")
                return
            else
                return
            end
        end
    end
end
env.memo_store_kd = function(p281, p282, p283)
    -- env.memo_store_kd  (original key: Ld)
    -- kind: wrapper
    -- Stores a computed value into cache Kd under an id key (memo write helper).
    p281.memo_cache_kd[p283] = p282
    return p281.memo_cache_kd[p283]
end
env.block5_decode_builder = function(u284, u285)
    -- env.block5_decode_builder  (original key: Tc)
    -- kind: closure_builder
    -- Builds a 5-char-block base85-style gsub decoder (bundle: gsub,band,char,rshift).
    return function(p286)
        local v288, v289, v290, v291
        v291 = #p286 % 5
        if 0 < v291 then
            v289 = 5 - v291
            v288 = ("~"):rep(v289)
            p286 = p286 .. v288
            local v294 = u284:base85_block_decoder({ u285[3], u285[2], u285[4] })
            v288 = u285[1][1](p286, ".....", v294)
            v290 = v291 > 0
            if v290 then
                v289 = 1
                v290 = -(5 - v291) - 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            else
                v289 = 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            end
        else
            local v294 = u284:base85_block_decoder({ u285[3], u285[2], u285[4] })
            v288 = u285[1][1](p286, ".....", v294)
            v290 = v291 > 0
            if v290 then
                v289 = 1
                v290 = -(5 - v291) - 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            else
                v289 = 1
                if v290 then
                    return v288.sub(v288, v289, v290)
                else
                    v290 = -1
                    return v288.sub(v288, v289, v290)
                end
            end
        end
    end
end
env.teleport_tool_iy_detection = function(u295, u296)
    -- env.teleport_tool_iy_detection  (original key: Yb)
    -- kind: closure_builder
    -- Detects Infinite-Yield-style teleport tooling.
    -- u296[1][1] ~ task (used via wait)
    -- u296[2][1] ~ Roblox Player (used via CharacterAdded)
    return function()
        local v298, v299, v300, v301, v302, v303, v304, v305, v306, v307
        while true do
            v303 = u296[1][1]["wait"]
            v304 = 1
            v303 = v303(v304)
            if v303 then
                while true do
                    v304 = u296[3][1]
                    v298 = "Teleport Tool"
                    v303 = v304.FindFirstChild
                    v305 = 45
                    v306 = 16
                    v299 = true
                    v303 = v303(v304, v298, v299)
                    v299 = u296[2][1]
                    v304 = nil
                    v298 = v299["Character"]
                    if v298 then

                    else
                        v299 = u296[2][1]["CharacterAdded"]
                        v298 = v299.Wait
                        v298 = v298(v299)
                    end
                    v300 = u296[2][1]["Backpack"]
                    v301 = "Teleport Tool"
                    v299 = v300.FindFirstChild
                    v302 = true
                    v299 = v299(v300, v301, v302)
                    v302 = "Teleport Tool"
                    v300 = v298.FindFirstChild
                    v301 = v298
                    v307 = true
                    v304 = v300(v301, v302, v307)
                    v301 = nil
                    v300 = v303 ~= v301
                    if v300 then

                    else
                        v301 = nil
                        v300 = v304 ~= v301
                    end
                    if v300 then

                    else
                        v301 = nil
                        v300 = v299 ~= v301
                    end
                    if v300 then
                        u296[4][1]("Skill issue. You are using IY")
                        if v305 < v306 then

                        else
                            break
                        end
                    else
                        break
                    end
                end
            else
                return
            end
        end
    end
end
env.wait_tostring_probe = function(u308, u309)
    -- env.wait_tostring_probe  (original key: Qb)
    -- kind: closure_builder
    -- Wait-based probe involving tostring of a bundled value.
    -- u309[1][1] ~ task (used via wait)
    return function()
        return tostring(u309[1][1]["wait"]())
    end
end
env.workspace_property_check = function(u315, u316)
    -- env.workspace_property_check  (original key: fb)
    -- kind: closure_builder
    -- Checks a workspace property for tampering.
    return function(...)
        local v318, v319, v320, v321, v322, v323, v324, v325, v327, v328
        v320 = u316[5][1]
        v321 = u315:write_fresh_table_key({ u316[3] })
        v320, v321 = v320(v321)
        v328 = u315:invoke_with_game({ u316[2] })
        v327 = u316[5][1]
        v327, v328 = v327(v328)
        v323 = u316[5][1]
        v324 = u315:workspace_assign_bait({ u316[3], u316[4] })
        v323, v324 = v323(v324)
        if v320 ~= false then
            u316[1][1](918)
        end
        v319 = tostring
        v322 = v321
        v322 = v319(v322)
        v325 = "ReplicatedFirst.Main.BubbleChat"
        v319 = v322.find
        v319 = v319(v322, v325)
        if not v319 then
            u316[1][1](919)
        end
        if v327 ~= false then
            u316[1][1](920)
        end
        v319 = tostring
        v322 = v328
        v322 = v319(v322)
        v325 = "ReplicatedFirst.Main.BubbleChat"
        v319 = v322.find
        v319 = v319(v322, v325)
        if not v319 then
            v319 = 921
            u316[1][1](v319)
            if v319 <= 216 then
                u316[1][1](923)
            else
                if v323 ~= false then
                    u316[1][1](923)
                end
            end
        else
            if v323 ~= false then
                u316[1][1](923)
            end
        end
        v319 = tostring
        v322 = v324
        v322 = v319(v322)
        v319 = v322.find
        v325 = "Unable to assign property Workspace. Property is read only"
        v319 = v319(v322, v325)
        if not v319 then
            u316[1][1](924)
        end
        return
    end
end
env.bait_call_no = function(u329, u330)
    -- env.bait_call_no  (original key: Cb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u330[1][1]("No")
    end
end
env.kick_message_format = function(u334, u335)
    -- env.kick_message_format  (original key: m)
    -- kind: closure_builder
    -- Formats the kick message string.
    return function(p336)
        local v337 = 5
        local v338, v339, v340, v341, v342, v343, v344, v345
        while true do
            local v346
            if v337 > 128 then
                if v337 < 216 then
                    v337 = 237
                    v346 = v338.FindService
                elseif v337 > 216 then
                    v346 = v338(v339, v340)
                    v338 = "You were kicked for: "
                    v343 = v346["LocalPlayer"]
                    v340 = p336 .. " | Pritiot's Secure Anticheat"
                    v337 = v341 < v342 and 216 or 418 - v337
                else
                    v337 = 30
                    v338 = v339 .. v340
                    v346 = v343
                    v343 = v343.Kick
                end
            elseif v337 >= 30 then
                if v337 > 70 then
                    v337 = 8960 / v337
                    v343 = u335[3][1]
                    v346 = "dete\0cted: " .. p336
                    v338 = v339
                else
                    if v337 <= 30 then
                        v343(v338, v339)
                        return
                    end
                    v343(v338)
                    v337 = v342 <= v341 and v337 + 146 or 27
                    v346 = v338
                    v338 = v339
                end
            elseif v337 > 5 then
                v340 = "Players\0\0\0\0\0\0\0"
                v346 = u335[2][1]
                v337 = v344 < v345 and 181 or 128
                v338 = v339
                v341 = 118
                v342 = 193
            else
                v343 = nil
                u335[1][1] = true
                v337 = p336 ~= v343 and 128 or 27
                v346 = v338
                v338 = v339
                v344 = 16
                v345 = 255
                v341 = 159
                v342 = 204
            end
            v339 = v338
            v338 = v346
        end
    end
end
env.call_http_get_method = function(u348, u349)
    -- env.call_http_get_method  (original key: Tb)
    -- kind: wrapper
    -- Invokes the resolved HttpGet method with a URL argument.
    return function()
        local v352 = u349[1][1]
        return v352.HttpGet(v352)
    end
end
env.unbox_values = (function()
    local function m(p354, p355, p356)
        if p356 >= p355 then
            return p354[p355], m(p354, p355 + 1, p356)
        end
    end
    return function(p357)
        return m(p357[1], 1, p357[2])
    end
end)()
env.get_http_get_padded = function(u358, u359)
    -- env.get_http_get_padded  (original key: rb)
    -- kind: closure_builder
    -- Resolves HttpGet with padding/whitespace bait in the lookup.
    return function()
        return u359[1][1]["HttpGet\0\0\0\0"]
    end
end
env.spawn_global_env_probe = function(u360, u361)
    -- env.spawn_global_env_probe  (original key: mb)
    -- kind: closure_builder
    -- Spawns a thread running the global environment probe.
    return function(...)
        local v364
        local v365 = u361[1][1]
        v364 = u360:global_env_probe({ u361[1], u361[2] })
        v365["spawn"](v364)
    end
end
env.http_get_bait_url = function(u366, u367)
    -- env.http_get_bait_url  (original key: Ub)
    -- kind: closure_builder
    -- Issues HttpGet against a bait URL as a probe.
    return function()
        local v370 = u367[1][1]
        return v370.HttpGet(v370, "v1_coming_soon_trust me")
    end
end
env.debug_timing_check = function(u373, u374)
    -- env.debug_timing_check  (original key: cb)
    -- kind: closure_builder
    -- Timing-based check using debug information.
    -- u374[13][1] ~ Roblox Workspace (used via Workspace)
    -- u374[4][1] ~ task (used via spawn, wait)
    -- u374[16][1] ~ coroutine (used via wrap)
    -- u374[10][1] ~ string (used via find)
    return function()
        local function setup_raw_access_hooks(...)
            local v1327, v1328, v1329
            local function rawset_with_hook_scan(p119, p120, p121)
                local v124, v126, v127, v128, v129, v130, v131, v132, v133
                for v126 = 1, 8, 1 do
                    v130 = u374[7][1]
                    v131 = u374[14][1]
                    v124 = v126
                    v133 = 102
                    v132 = 93
                    v131, v130 = v131(v130, v124)
                    v124 = v131
                    if v131 then
                        v127 = u374[11][1]
                        v128 = v130
                        v127 = v127(v128)
                        v128 = "table"
                        v124 = v127 == v128
                        if v132 <= v133 then
                            if v124 then
                                v127 = rawget
                                v129 = "hookfunction"
                                v128 = v130
                                v127 = v127(v128, v129)
                                v128 = nil
                                v124 = v127 ~= v128
                            end
                            if v124 then
                                v124 = true
                                v1329[1] = v124
                                break
                            end
                        else
                            break
                        end
                    else
                        if v124 then
                            v127 = rawget
                            v129 = "hookfunction"
                            v128 = v130
                            v127 = v127(v128, v129)
                            v128 = nil
                            v124 = v127 ~= v128
                        end
                        if v124 then
                            v124 = true
                            v1329[1] = v124
                            break
                        end
                    end
                end
                rawset(p119, p120, p121)
                return
            end
            local function rawget_with_hook_scan(p892, p893)
                local v895, v896, v899, v900, v901, v902, v903
                for v899 = 1, 8, 1 do
                    v903 = u374[14][1]
                    v900 = u374[7][1]
                    v901 = v899
                    v903, v900 = v903(v900, v901)
                    v901 = v903
                    if v903 then
                        v895 = u374[11][1]
                        v896 = v900
                        v895 = v895(v896)
                        v896 = "table"
                        v901 = v895 == v896
                    end
                    if v901 then
                        v902 = "hookfunction"
                        v895 = rawget
                        v896 = v900
                        v895 = v895(v896, v902)
                        v896 = nil
                        v901 = v895 ~= v896
                    end
                    if v901 then
                        v901 = true
                        v1329[1] = v901
                        break
                    end
                end
                v899 = rawget
                return v899(p892, p893)
            end
            local v1330, v1331
            v1329 = { [3] = 1, [1] = false }
            v1329[2] = v1329
            v1330 = u374[3][1]
            v1328 = rawget_with_hook_scan
            v1327 = {}
            v1331 = {}
            v1327["__index"] = v1328
            v1328 = rawset_with_hook_scan
            v1327["__newindex"] = v1328
            v1330 = v1330(v1331, v1327)
            v1331 = v1330["poke"]
            v1327 = true
            v1330["poke"] = v1327
            if v1329[1] then
                u374[1][1]("bro dtc dtc lol dtc")
                return v1329[1]
            else
                return v1329[1]
            end
        end
        local function check_metamethod_bait_results(...)
            local function probe_game_index_call()
                local v597 = {}
                u374[9][1](game, v597, 1)
            end
            local function probe_readonly_workspace()
                u374[13][1]["Workspace"] = u374[2][1]
            end
            local function probe_newindex_table_key()
                u374[13][1][{}] = 1
            end
            local v318, v319, v320, v321, v322, v323, v324, v325, v327, v328
            v320 = u374[14][1]
            v321 = probe_newindex_table_key
            v320, v321 = v320(v321)
            v328 = probe_game_index_call
            v327 = u374[14][1]
            v327, v328 = v327(v328)
            v323 = u374[14][1]
            v324 = probe_readonly_workspace
            v323, v324 = v323(v324)
            if v320 ~= false then
                u374[1][1](918)
            end
            v319 = tostring
            v322 = v321
            v322 = v319(v322)
            v325 = "ReplicatedFirst.Main.BubbleChat"
            v319 = v322.find
            v319 = v319(v322, v325)
            if not v319 then
                u374[1][1](919)
            end
            if v327 ~= false then
                u374[1][1](920)
            end
            v319 = tostring
            v322 = v328
            v322 = v319(v322)
            v325 = "ReplicatedFirst.Main.BubbleChat"
            v319 = v322.find
            v319 = v319(v322, v325)
            if not v319 then
                v319 = 921
                u374[1][1](v319)
                if v319 <= 216 then
                    u374[1][1](923)
                else
                    if v323 ~= false then
                        u374[1][1](923)
                    end
                end
            else
                if v323 ~= false then
                    u374[1][1](923)
                end
            end
            v319 = tostring
            v322 = v324
            v322 = v319(v322)
            v319 = v322.find
            v325 = "Unable to assign property Workspace. Property is read only"
            v319 = v319(v322, v325)
            if not v319 then
                u374[1][1](924)
            end
            return
        end
        local function check_global_function_hooks(...)
            local function probe_invalid_instance_class()
                -- forwarder: calls u374[15][1] with its arguments
                return u374[15][1](u374[8][1]["new"]("StateMachineTransitionDefinition"))
            end
            local v472, v473, v474
            local function store_probe_result()
                local v616 = u374[7][1](2)
                v474[1] = v616
            end
            local v475 = nil
            v474 = { [3] = 1, [1] = nil }
            v474[2] = v474
            u374[6][1](probe_invalid_instance_class, store_probe_result)
            v472 = v474[1]["getgenv"]
            if v472 then
                if v472 then
                    if v472 then
                        u374[1][1](122)
                        return
                    else
                        return
                    end
                else
                    if v474[1]["getfenv"] ~= u374[5][1] then
                        u374[1][1](122)
                        return
                    else
                        return
                    end
                end
            else
                v473 = v474[1]["print"]
                v475 = print
                v472 = v473 ~= v475
                if v472 then
                    if v472 then
                        u374[1][1](122)
                        return
                    else
                        return
                    end
                else
                    if v474[1]["getfenv"] ~= u374[5][1] then
                        u374[1][1](122)
                        return
                    else
                        return
                    end
                end
            end
        end
        local function spawn_global_env_check(...)
            local function check_global_env_tamper()
                local v530, v531
                while true do
                    v530 = u374[4][1]["wait"]
                    v531 = 5
                    v530 = v530(v531)
                    if v530 then
                        _G = nil
                        v530 = _G
                        shared = nil
                        if v530 then

                        else
                            v530 = shared
                        end
                        if v530 then
                            u374[1][1]("_G")
                        end
                    else
                        return
                    end
                end
            end
            u374[4][1]["spawn"](check_global_env_tamper)
        end
        local function check_debug_info_consistency(...)
            local v227, v228, v229, v230, v231, v232, v233, v235
            v227 = u374[5][1]
            v228 = u374[16][1]
            v230 = u374[12][1]["info"]
            v231 = v228["running"]
            v232 = 185
            v231 = v231()
            v228 = 0
            v235 = 33
            v229 = "f"
            v230 = u373.box_values(v230(v231, v228, v229))
            v227 = v227(u373.unbox_values(v230))
            v230 = u374[5][1]
            v228 = u374[12][1]
            v231 = v228["info"]
            v229 = u374[4][1]
            local v236 = u373.noop_kb
            v228 = v229["spawn"]
            v229 = v236
            v228 = v228(v229)
            v229 = 0
            v233 = "f"
            v231 = u373.box_values(v231(v228, v229, v233))
            v230 = v230(u373.unbox_values(v231))
            if v232 <= v229 then
                v232 = 92
                if v231 ~= v227 then
                    u374[1][1]("Mismatch #3 mkay?")
                end
                if v227["getrenv"] then
                    u374[1][1](11)
                end
                if v230["getrenv"] then
                    v229 = 21
                    u374[1][1](v229)
                    if v232 < v229 then
                        u374[1][1](32)
                    else
                        if v231["getrenv"] then
                            u374[1][1](32)
                        end
                    end
                else
                    if v231["getrenv"] then
                        u374[1][1](32)
                    end
                end
            else
                v231 = u374[5][1]
                v229 = assert
                v228 = u374[12][1]["info"]
                v233 = "f"
                v228 = u373.box_values(v228(v229, v233))
                v231 = v231(u373.unbox_values(v228))
                if v227 ~= v230 then
                    u374[1][1]("Mismatch #1 mkay? ")
                    if 198 < v235 then
                        u374[1][1]("Mismatch #3 mkay?")
                        if v227["getrenv"] then
                            u374[1][1](11)
                        end
                        if v230["getrenv"] then
                            v229 = 21
                            u374[1][1](v229)
                            if v232 < v229 then
                                u374[1][1](32)
                            else
                                if v231["getrenv"] then
                                    u374[1][1](32)
                                end
                            end
                        else
                            if v231["getrenv"] then
                                u374[1][1](32)
                            end
                        end
                    else
                        v235 = 190
                        v232 = 8
                        if v230 ~= v231 then
                            u374[1][1]("Mismatch #2 mkay?")
                            if v235 <= v232 then

                            else
                                v232 = 92
                                if v231 ~= v227 then
                                    u374[1][1]("Mismatch #3 mkay?")
                                end
                                if v227["getrenv"] then
                                    u374[1][1](11)
                                end
                                if v230["getrenv"] then
                                    v229 = 21
                                    u374[1][1](v229)
                                    if v232 < v229 then
                                        u374[1][1](32)
                                    else
                                        if v231["getrenv"] then
                                            u374[1][1](32)
                                        end
                                    end
                                else
                                    if v231["getrenv"] then
                                        u374[1][1](32)
                                    end
                                end
                            end
                        else
                            v232 = 92
                            if v231 ~= v227 then
                                u374[1][1]("Mismatch #3 mkay?")
                            end
                            if v227["getrenv"] then
                                u374[1][1](11)
                            end
                            if v230["getrenv"] then
                                v229 = 21
                                u374[1][1](v229)
                                if v232 < v229 then
                                    u374[1][1](32)
                                else
                                    if v231["getrenv"] then
                                        u374[1][1](32)
                                    end
                                end
                            else
                                if v231["getrenv"] then
                                    u374[1][1](32)
                                end
                            end
                        end
                    end
                else
                    v235 = 190
                    v232 = 8
                    if v230 ~= v231 then
                        u374[1][1]("Mismatch #2 mkay?")
                        if v235 <= v232 then

                        else
                            v232 = 92
                            if v231 ~= v227 then
                                u374[1][1]("Mismatch #3 mkay?")
                            end
                            if v227["getrenv"] then
                                u374[1][1](11)
                            end
                            if v230["getrenv"] then
                                v229 = 21
                                u374[1][1](v229)
                                if v232 < v229 then
                                    u374[1][1](32)
                                else
                                    if v231["getrenv"] then
                                        u374[1][1](32)
                                    end
                                end
                            else
                                if v231["getrenv"] then
                                    u374[1][1](32)
                                end
                            end
                        end
                    else
                        v232 = 92
                        if v231 ~= v227 then
                            u374[1][1]("Mismatch #3 mkay?")
                        end
                        if v227["getrenv"] then
                            u374[1][1](11)
                        end
                        if v230["getrenv"] then
                            v229 = 21
                            u374[1][1](v229)
                            if v232 < v229 then
                                u374[1][1](32)
                            else
                                if v231["getrenv"] then
                                    u374[1][1](32)
                                end
                            end
                        else
                            if v231["getrenv"] then
                                u374[1][1](32)
                            end
                        end
                    end
                end
            end
            return
        end
        local function protected_call_blocked_check(p1123, p1124, ...)
            local v1126, v1127, v1128, v1129, v1130, v1131
            local function invoke_unpacked_args()
                return p1123[1][p1124[1]](unpack(v1131[1]))
            end
            local v1132, v1133
            while true do
                p1123 = { [3] = 1, [1] = p1123 }
                p1123[2] = p1123
                p1124 = { [3] = 1, [1] = p1124 }
                p1124[2] = p1124
                v1133 = {}
                v1132 = u373.box_values(...)
                u373.store_varargs(v1133, 1, u373.unbox_values(v1132))
                v1131 = { [3] = 1, [1] = v1133 }
                v1131[2] = v1131
                v1133 = xpcall
                v1132 = invoke_unpacked_args
                v1126 = u373.noop_ob
                v1128 = 219
                v1129 = 142
                v1133, v1132 = v1133(v1132, v1126)
                v1126 = tostring
                v1127 = v1132
                v1126 = v1126(v1127)
                local __exit1 = 0
                while true do
                    v1127 = v1126
                    v1126 = v1126.lower
                    v1127 = v1126(v1127)
                    v1126 = v1127.find
                    v1130 = "blocked"
                    v1126 = v1126(v1127, v1130)
                    if v1126 then
                        __exit1 = 2
                        break
                    else
                        v1126 = tostring
                        v1127 = v1132
                        v1127 = v1126(v1127)
                        v1126 = v1127.lower
                        v1127 = v1126(v1127)
                        v1130 = "security"
                        v1126 = v1127.find
                        if v1128 <= v1129 then

                        else
                            __exit1 = 1
                            break
                        end
                    end
                end
                if __exit1 == 1 then
                    v1126 = v1126(v1127, v1130)
                    v1128 = 40
                    v1129 = 213
                    if v1126 then
                        u374[1][1]("Blocked function. [0x1]")
                        if v1128 < v1129 then
                            return
                        end
                    else
                        return
                    end
                else
                    v1128 = 40
                    v1129 = 213
                    if v1126 then
                        u374[1][1]("Blocked function. [0x1]")
                        if v1128 < v1129 then
                            return
                        end
                    else
                        return
                    end
                end
            end
        end
        local function check_httpget_larp(...)
            local function probe_httpget_larp_string()
                local v370 = u374[13][1]
                return v370.HttpGet(v370, "v1_coming_soon_trust me")
            end
            local function probe_httpget_no_argument()
                local v352 = u374[13][1]
                return v352.HttpGet(v352)
            end
            local v1200, v1201, v1202, v1203, v1204, v1205
            v1204 = probe_httpget_no_argument
            v1203 = u374[14][1]
            v1203, v1204 = v1203(v1204)
            v1205 = probe_httpget_larp_string
            v1202 = u374[14][1]
            v1202, v1205 = v1202(v1205)
            if v1203 then
                u374[1][1]("No larping!")
                if v1202 then
                    u374[1][1]("Nice larp.")
                    if v1204 ~= v1205 then
                        u374[1][1]("LARP")
                        return
                    else
                        return
                    end
                else
                    if v1204 ~= v1205 then
                        u374[1][1]("LARP")
                        return
                    else
                        return
                    end
                end
            else
                if v1202 then
                    u374[1][1]("Nice larp.")
                    if v1204 ~= v1205 then
                        u374[1][1]("LARP")
                        return
                    else
                        return
                    end
                else
                    if v1204 ~= v1205 then
                        u374[1][1]("LARP")
                        return
                    else
                        return
                    end
                end
            end
        end
        local function check_newindex_hookfunction(...)
            local v150, v151, v152, v153, v154, v155, v156, v157, v158, v159
            v159 = u373.newindex_trigger_setup
            v158 = u374[14][1]
            v158, v159 = v158(v159)
            v153 = u374[14][1]
            v152 = u373.trip_invalid_compare
            v153, v152 = v153(v152)
            if v158 then
                u374[1][1]("Hookfunction [0x1]")
                v157 = 230
                v156 = 26
                if v153 then
                    u374[1][1]("Hookfunction [0x2]")
                    v151 = tostring
                    v154 = v159
                    v154 = v151(v154)
                    v155 = "'__newindex' chain too long; possible loop"
                    v151 = v154.find
                    v151 = v151(v154, v155)
                    if not v151 then
                        u374[1][1]("Hookfunction [0x3]")
                        if v156 < v157 then
                            v151 = tostring
                            v154 = v152
                            v154 = v151(v154)
                            v151 = v154.find
                            v155 = "attempt to compare number < table"
                            v151 = v151(v154, v155)
                            if not v151 then
                                u374[1][1]("Hookfunction [0x4]")
                                return
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u374[1][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    end
                else
                    v151 = tostring
                    v154 = v159
                    v154 = v151(v154)
                    v155 = "'__newindex' chain too long; possible loop"
                    v151 = v154.find
                    v151 = v151(v154, v155)
                    if not v151 then
                        u374[1][1]("Hookfunction [0x3]")
                        if v156 < v157 then
                            v151 = tostring
                            v154 = v152
                            v154 = v151(v154)
                            v151 = v154.find
                            v155 = "attempt to compare number < table"
                            v151 = v151(v154, v155)
                            if not v151 then
                                u374[1][1]("Hookfunction [0x4]")
                                return
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u374[1][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    end
                end
            else
                v157 = 230
                v156 = 26
                if v153 then
                    u374[1][1]("Hookfunction [0x2]")
                    v151 = tostring
                    v154 = v159
                    v154 = v151(v154)
                    v155 = "'__newindex' chain too long; possible loop"
                    v151 = v154.find
                    v151 = v151(v154, v155)
                    if not v151 then
                        u374[1][1]("Hookfunction [0x3]")
                        if v156 < v157 then
                            v151 = tostring
                            v154 = v152
                            v154 = v151(v154)
                            v151 = v154.find
                            v155 = "attempt to compare number < table"
                            v151 = v151(v154, v155)
                            if not v151 then
                                u374[1][1]("Hookfunction [0x4]")
                                return
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u374[1][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    end
                else
                    v151 = tostring
                    v154 = v159
                    v154 = v151(v154)
                    v155 = "'__newindex' chain too long; possible loop"
                    v151 = v154.find
                    v151 = v151(v154, v155)
                    if not v151 then
                        u374[1][1]("Hookfunction [0x3]")
                        if v156 < v157 then
                            v151 = tostring
                            v154 = v152
                            v154 = v151(v154)
                            v151 = v154.find
                            v155 = "attempt to compare number < table"
                            v151 = v151(v154, v155)
                            if not v151 then
                                u374[1][1]("Hookfunction [0x4]")
                                return
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        v151 = tostring
                        v154 = v152
                        v154 = v151(v154)
                        v151 = v154.find
                        v155 = "attempt to compare number < table"
                        v151 = v151(v154, v155)
                        if not v151 then
                            u374[1][1]("Hookfunction [0x4]")
                            return
                        else
                            return
                        end
                    end
                end
            end
        end
        local function check_tostring_metamethod(...)
            local function probe_wait_tostring()
                return tostring(u374[4][1]["wait"]())
            end
            local v510, v511, v512, v513, v514, v515, v516
            local function probe_holder_tostring()
                return tostring(v516[1])
            end
            v516 = { [3] = 1, [1] = {} }
            v516[2] = v516
            v511 = probe_wait_tostring
            v514 = u374[3][1]
            v515 = v516[1]
            v510 = {}
            local v517 = "__tostring"
            v510[v517] = v511
            v512 = 209
            v513 = 210
            v514(v515, v510)
            v514 = u374[14][1]
            v515 = probe_holder_tostring
            v514, v515 = v514(v515)
            if v514 then
                u374[1][1]("Invalid metamethod behavior. [0x1]")
                if v512 <= v513 then
                    v512 = 238
                    v513 = 247
                    if v515 ~= "thread is not yieldable" then
                        while true do
                            u374[1][1]("Invalid metamethod behavior. [0x2]")
                            if v513 < v512 then

                            else
                                return
                            end
                        end
                    end
                else
                    while true do
                        u374[1][1]("Invalid metamethod behavior. [0x2]")
                        if v513 < v512 then

                        else
                            return
                        end
                    end
                end
            else
                v512 = 238
                v513 = 247
                if v515 ~= "thread is not yieldable" then
                    while true do
                        u374[1][1]("Invalid metamethod behavior. [0x2]")
                        if v513 < v512 then

                        else
                            return
                        end
                    end
                end
            end
            return
        end
        local state = 1
        local v376, v377, v378, v379, v380, v381, v382, v383, v384, v385, v386, v387, v388, v389
        local function protected_spawn_http_baits()
            local function spawn_http_bait_calls()
                local function fire_bait_offensive()
                    v384[1]("Jews")
                end
                local function fire_bait_south_larp()
                    v383[1]("ImGoingDownToSouthLarp")
                end
                local function fire_bait_south_park()
                    v382[1]("DoYouKnowHowToStartAFireSouthPark")
                end
                local function fire_bait_tsundere()
                    v389[1]("Tsundere")
                end
                local function fire_bait_no()
                    v385[1]("No")
                end
                local function fire_bait_tsundere_femboy()
                    v387[1]("TsundereFemboy")
                end
                local function fire_bait_test()
                    v386[1]("Test")
                end
                local function probe_http_request_internal()
                    local v606, v607, v608, v609, v610
                    v606 = v388[1]
                    v609 = "HttpService"
                    v608 = u374[13][1]
                    v607 = v608.GetService
                    v607 = v607(v608, v609)
                    v608 = "RequestInternal"
                    v609 = u374[13][1]
                    v610 = {}
                    v606(v607, v608, v609, v610)
                    return
                end
                local v1209, v1210
                u374[4][1]["spawn"](probe_http_request_internal)
                u374[4][1]["spawn"](fire_bait_test)
                u374[4][1]["spawn"](fire_bait_tsundere_femboy)
                v1210 = u374[4][1]
                v1209 = v1210["spawn"]
                v1210 = fire_bait_tsundere
                v1209(v1210)
                u374[4][1]["spawn"](fire_bait_south_park)
                v1210 = u374[4][1]
                if 133 <= 104 then
                    u374[4][1]["spawn"](fire_bait_south_larp)
                    return
                else
                    v1210["spawn"](fire_bait_no)
                    u374[4][1]["spawn"](fire_bait_offensive)
                    u374[4][1]["spawn"](fire_bait_south_larp)
                    return
                end
            end
            local _, _ = u374[14][1](spawn_http_bait_calls)
        end
        local v390, v391, v392, v393, v394, v395, v396, v397, v398, v399, v400, v401, v402
        -- de-flattened dispatcher: 35 states (1, 20, 21, 37, 48, 50, 55, 61, 62, 64, 71, 73, 77, 102, 103, 119, 122, 123, 130, 131, 143, 153, 154, 157, 158, 167, 178, 193, 200, 217, 223, 224, 231, 253, 254)
        -- genuine detection loop (not a linear chain); entry state 1
        -- firing order (state -> successor; | = runtime branch):
        --   1->157, 20->21|253, 21->103, 37->1|55, 48->167|20, 50->119|55, 55->178|50, 61->193|153
        --   62->21|71, 64->231|131, 71->21|122, 73->130, 77->21|64, 102->62|71, 103->254|61, 119->224
        --   122->200, 123->61, 130->21|48, 131->231|122, 143->154, 153->178, 154->158, 157->119|37
        --   158->167|20, 167->ret, 178->143|158, 193->178, 200->223, 217->21|102, 223->217|102, 224->73
        --   231->21|122, 253->77|64, 254->123
        -- loop back-edge(s): 20->21, 77->21, 231->21, 217->21, 62->21, 71->21, 71->122, 37->1, 50->55; return state(s): 167
        while true do
            if state == 1 then
                v387 = debug
                state = 157
                v382 = warn
                v388 = print
                v384 = v387["info"]
                v385 = v387["traceback"]
                v398 = 153
                v386 = {}
                v397 = 156
            elseif state == 20 then
                v381 = 198
                v376 = 1
                if v381 ~= v381 then
                    state = 21
                else
                    state = 253
                end
                v380 = 1
                v379 = v393
            elseif state == 21 then
                state = 103
                v380 = u374[14][1]
                v381 = v379
            elseif state == 37 then
                v400 = v390["resume"]
                v396 = gcinfo
                v390 = v390["yield"]
                v394 = u374[5][1]
                v395 = os
                v399 = v395["time"]
                if v391 < v392 then
                    state = 1
                else
                    state = 55
                end
                v398 = 96
                v397 = 230
            elseif state == 48 then
                local v405
                v394, v396, v405 = u373.generic_iterator(v394, nil, nil)
                v395, v393 = v394(v396, v405)
                if v395 == nil then
                    state = 167
                else
                    state = 20
                end
                v399 = v395
            elseif state == 50 then
                v382 = type
                v388 = typeof
                v386[17] = v388
                v386[18] = v382
                local v406 = { [3] = 1, [1] = check_tostring_metamethod }
                v406[2] = v406
                if v392 < v391 then
                    state = 119
                else
                    state = 55
                end
                v402 = v386
                v386 = v406
            elseif state == 55 then
                local v407 = v395["clock"]
                v401 = pairs
                v393 = v395["date"]
                v379 = ipairs
                v386[3] = v384
                v386[5] = v387
                v386[10] = v394
                v386[7] = v383
                v386[2] = v382
                v386[4] = v385
                v386[1] = v388
                v386[12] = v399
                v386[15] = v401
                v386[13] = v407
                v386[14] = v393
                v386[8] = v400
                v386[11] = v396
                v386[9] = v390
                v386[6] = v389
                v386[16] = v379
                if v397 < v398 then
                    state = 178
                else
                    state = 50
                end
                v395 = v407
                v391 = 167
                v392 = 132
            elseif state == 61 then
                if v376 then
                    state = 193
                else
                    state = 153
                end
            elseif state == 62 then
                if v380 < v381 then
                    state = 21
                else
                    state = 71
                end
            elseif state == 64 then
                if v376 ~= v376 then
                    state = 231
                else
                    state = 131
                end
            elseif state == 71 then
                if v376 ~= v376 then
                    state = 21
                else
                    state = 122
                end
            elseif state == 73 then
                v400 = check_newindex_hookfunction
                state = 130
                v390 = check_httpget_larp
                v394 = u374[4][1]["spawn"]
                v396 = protected_spawn_http_baits
            elseif state == 77 then
                if v381 < v380 then
                    state = 21
                else
                    state = 64
                end
            elseif state == 102 then
                if v376 <= 0 then
                    state = 62
                else
                    state = 71
                end
            elseif state == 103 then
                v380, v381 = v380(v381)
                v376 = not v380
                if v376 then
                    state = 254
                else
                    state = 61
                end
            elseif state == 119 then
                v388 = { [3] = 1, [1] = protected_call_blocked_check }
                v388[2] = v388
                v382 = { [3] = 1, [1] = check_debug_info_consistency }
                state = 224
                v382[2] = v382
                v384 = { [3] = 1, [1] = spawn_global_env_check }
                v384[2] = v384
                v385 = check_global_function_hooks
                v398 = 110
                v397 = 206
            elseif state == 122 then
                state = 200
                v377 = u374[16][1]["wrap"]
                v378 = v379
            elseif state == 123 then
                state = 61
                v376 = v376(v377, v378)
            elseif state == 130 then
                v394(v396)
                if v397 <= v398 then
                    state = 21
                else
                    state = 48
                end
                v394 = v402
            elseif state == 131 then
                if v376 <= 0 then
                    state = 231
                else
                    state = 122
                end
            elseif state == 143 then
                state = 154
                v401 = u374[1][1]
                v379 = "Function Hook. [0x1]"
            elseif state == 153 then
                v401 = false
                state = 178
                v376 = v401
            elseif state == 154 then
                state = 158
                v401(v379)
            elseif state == 157 then
                v400 = coroutine
                v387 = v400["create"]
                v389 = v400["wrap"]
                v383 = v400["running"]
                if v397 < v398 then
                    state = 119
                else
                    state = 37
                end
                v390 = v400
                v391 = 216
                v392 = 76
            elseif state == 158 then
                v395, v393 = v394(v396, v399)
                if v395 == nil then
                    state = 167
                else
                    state = 20
                end
                v399 = v395
            elseif state == 167 then
                return
            elseif state == 178 then
                if v401 then
                    state = 143
                else
                    state = 158
                end
            elseif state == 193 then
                v401 = true
                state = 178
                v376 = v401
            elseif state == 200 then
                v377 = v377(v378)
                state = 223
                v379 = v377
            elseif state == 217 then
                if v381 < v380 then
                    state = 21
                else
                    state = 102
                end
            elseif state == 223 then
                v380 = v380 + v376
                if v376 > 0 then
                    state = 217
                else
                    state = 102
                end
            elseif state == 224 then
                v385 = { [3] = 1, [1] = v385 }
                v385[2] = v385
                v387 = { [3] = 1, [1] = u373:string_tamper_detection({ u374[6], u374[1], u374[13] }) }
                v387[2] = v387
                v389 = { [3] = 1, [1] = check_metamethod_bait_results }
                v389[2] = v389
                state = 73
                v383 = { [3] = 1, [1] = setup_raw_access_hooks }
                v383[2] = v383
            elseif state == 231 then
                if v380 < v381 then
                    state = 21
                else
                    state = 122
                end
            elseif state == 253 then
                if v376 > 0 then
                    state = 77
                else
                    state = 64
                end
            elseif state == 254 then
                v378 = "C stack overflow"
                state = 123
                v376 = u374[10][1]["find"]
                v377 = v381
            end
        end
    end
end
env.memo_band_ed = function(p409, p410, p411, p412)
    -- env.memo_band_ed  (original key: Id)
    -- kind: bitop
    -- Memoised bitwise AND over cache Ed; MBA-obfuscated formula.
    p409.memo_cache_ed[p412] = p409.bit_bnot(p409.bit_bor(p409.bit_bnot(p410), p409.bit_bnot(p411))) + (-p410 + (p411 + (-2 * p409.bit_bnot(p410) + -p409.bit_bxor(p410, p411)) + 2 * p409.bit_bxor(p409.bit_bnot(p410), p409.bit_bnot(p411)))) + 2 * p409.bit_bnot(p409.bit_bor(p410, p411))
    return p409.memo_cache_ed[p412]
end
env.get_marker_field = function(u413, u414)
    -- env.get_marker_field  (original key: Xa)
    -- kind: closure_builder
    -- Reads a marker/flag field from a bundled table.
    return function()
        return u414[1][1]["____"]
    end
end
env.get_can_collide = function(u415, u416)
    -- env.get_can_collide  (original key: Pa)
    -- kind: closure_builder
    -- Reads the CanCollide property of a bundled part.
    return function()
        return u416[1][1]["CanCollide"]
    end
end
env.memo_cache_md = {}
env.string_tamper_detection = function(u417, u418)
    -- env.string_tamper_detection  (original key: db)
    -- kind: closure_builder
    -- Detects tampering with string library functions.
    -- u418[3][1] ~ Roblox Instance (used via parent, Name)
    return function(...)
        local function read_name_property()
            return u418[3][1]["Name"]
        end
        local function read_table_keyed_member()
            return u418[3][1][{}]
        end
        local function read_httpget_padded_key()
            return u418[3][1]["HttpGet\0\0\0\0"]
        end
        local function read_parent_property()
            return u418[3][1]["parent"]
        end
        local function read_httpget_method()
            return u418[3][1]["HttpGet"]
        end
        local state = 93
        local v420, v421, v422, v423, v424, v425, v426
        local function set_string_tamper_flag_2()
            v426[1] = true
        end
        local v427, v428, v429, v430, v431, v432, v433
        local function set_string_tamper_marker()
            v433[1] = "have"
        end
        local v434 = nil
        local function set_string_tamper_flag()
            v434[1] = true
        end
        local v435 = nil
        local function mark_hook_detected()
            local v1633 = v435[2]
            local v1634 = v435[3]
            v1633[v1634] = true
            u418[2][1]("Great hook bro")
        end
        local v436, v437
        -- de-flattened dispatcher: 41 states (4, 5, 6, 11, 12, 14, 17, 23, 31, 48, 53, 63, 72, 93, 101, 108, 114, 119, 129, 131, 132, 133, 143, 155, 157, 159, 171, 174, 177, 178, 191, 196, 204, 207, 211, 212, 238, 240, 241, 250, 255)
        -- genuine detection loop (not a linear chain); entry state 93
        -- firing order (state -> successor; | = runtime branch):
        --   4->131, 5->101, 6->48, 11->143|72, 12->178, 14->157, 17->204, 23->250|207
        --   31->241, 48->108, 53->31|159, 63->212, 72->17|5, 93->12, 101->191|240, 108->129
        --   114->72|63, 119->53, 129->114, 131->23|196, 132->14|177, 133->11, 143->171, 155->133
        --   157->177|159, 159->ret, 171->72, 174->207|155, 177->4|23, 178->6|14, 191->238, 196->119
        --   204->5, 207->155|11, 211->255, 212->211|132, 238->240, 240->196|53, 241->159, 250->174
        --   255->72|132
        -- loop back-edge(s): none; return state(s): 159
        while true do
            if state == 4 then
                v421 = "I hate you vibecoder"
                state = 131
                v420 = u418[2][1]
            elseif state == 5 then
                v420 = typeof
                state = 101
                v421 = v429
            elseif state == 6 then
                v431 = u418[1][1]
                v424 = set_string_tamper_flag
                v432 = read_httpget_method
                state = 48
                v428 = 121
                v427 = 156
            elseif state == 11 then
                v420 = nil
                if v432 ~= v420 then
                    state = 143
                else
                    state = 72
                end
            elseif state == 12 then
                v434 = { [3] = 1, [1] = v434 }
                v434[2] = v434
                v433 = { [3] = 1, [1] = v433 }
                state = 178
                v433[2] = v433
                v426 = { [3] = 1, [1] = v426 }
                v426[2] = v426
                v436 = u418[1][1]
                v437 = read_parent_property
                v431 = mark_hook_detected
            elseif state == 14 then
                state = 157
                v421 = "Skill issue"
                v420 = u418[2][1]
            elseif state == 17 then
                v420 = u418[2][1]
                state = 204
                v421 = "WHAT???"
            elseif state == 23 then
                v420 = true
                if v425 ~= v420 then
                    state = 250
                else
                    state = 207
                end
                v428 = 113
                v427 = 99
            elseif state == 31 then
                v421 = "i hate noobs like u"
                state = 241
                v420 = u418[2][1]
            elseif state == 48 then
                v431, v432 = v431(v432, v424)
                v425 = set_string_tamper_marker
                v424 = u418[1][1]
                state = 108
                v422 = read_httpget_padded_key
            elseif state == 53 then
                v420 = nil
                if v423 ~= v420 then
                    state = 31
                else
                    state = 159
                end
            elseif state == 63 then
                state = 212
                v420 = u417.noop_xb
                v428 = 172
                v427 = 229
            elseif state == 72 then
                v420 = nil
                if v422 ~= v420 then
                    state = 17
                else
                    state = 5
                end
            elseif state == 93 then
                state = 12
                v435 = { [3] = 1, [1] = nil }
                v435[2] = v435
                v428 = 17
                v433 = nil
                v434 = nil
                v427 = 125
                v426 = nil
            elseif state == 101 then
                v420 = v420(v421)
                v421 = "string"
                if v420 ~= v421 then
                    state = 191
                else
                    state = 240
                end
            elseif state == 108 then
                state = 129
            elseif state == 114 then
                v425, v429 = v425(v429, v430)
                v423 = read_table_keyed_member
                v430 = u418[1][1]
                if v427 <= v428 then
                    state = 72
                else
                    state = 63
                end
            elseif state == 119 then
                state = 53
                v420(v421)
            elseif state == 129 then
                state = 114
                v424, v422 = v424(v422, v425)
                v430 = set_string_tamper_flag_2
                v425 = u418[1][1]
                v429 = read_name_property
            elseif state == 131 then
                v420(v421)
                if v427 < v428 then
                    state = 23
                else
                    state = 196
                end
            elseif state == 132 then
                v420 = false
                if v431 ~= v420 then
                    state = 14
                else
                    state = 177
                end
                v428 = 255
                v427 = 83
            elseif state == 133 then
                state = 11
                v420(v421)
            elseif state == 143 then
                state = 171
                v421 = "What?"
                v420 = u418[2][1]
            elseif state == 155 then
                state = 133
                v421 = "No."
                v420 = u418[2][1]
            elseif state == 157 then
                v420(v421)
                if v427 < v428 then
                    state = 177
                else
                    state = 159
                end
            elseif state == 159 then
                return
            elseif state == 171 then
                state = 72
                v420(v421)
            elseif state == 174 then
                v420(v421)
                if v427 < v428 then
                    state = 207
                else
                    state = 155
                end
            elseif state == 177 then
                v420 = false
                if v424 ~= v420 then
                    state = 4
                else
                    state = 23
                end
                v428 = 177
                v427 = 89
            elseif state == 178 then
                v436, v437 = v436(v437, v431)
                if v428 <= v427 then
                    state = 6
                else
                    state = 14
                end
            elseif state == 191 then
                state = 238
                v420 = u418[2][1]
                v421 = v429
            elseif state == 196 then
                v421 = "noob"
                state = 119
                v420 = u418[2][1]
            elseif state == 204 then
                state = 5
                v420(v421)
            elseif state == 207 then
                v420 = nil
                if v437 ~= v420 then
                    state = 155
                else
                    state = 11
                end
            elseif state == 211 then
                v420 = u418[2][1]
                state = 255
                v421 = "Noob"
            elseif state == 212 then
                v430, v423 = v430(v423, v420)
                v420 = true
                if v436 ~= v420 then
                    state = 211
                else
                    state = 132
                end
            elseif state == 238 then
                state = 240
                v420(v421)
            elseif state == 240 then
                v420 = false
                if v430 ~= v420 then
                    state = 196
                else
                    state = 53
                end
            elseif state == 241 then
                state = 159
                v420(v421)
            elseif state == 250 then
                v421 = "#detectdat"
                state = 174
                v420 = u418[2][1]
            elseif state == 255 then
                v420(v421)
                if v427 < v428 then
                    state = 72
                else
                    state = 132
                end
            end
        end
    end
end
env.dev_console_visible_check = function(u438, u439)
    -- env.dev_console_visible_check  (original key: pc)
    -- kind: closure_builder
    -- Checks whether the developer console is visible.
    return function()
        local v442 = u439[2][1]
        local v444 = v442.GetCore(v442, "DevConsoleVisible")
        u439[1][1] = v444
    end
end
env.get_full_name = function(u445, u446)
    -- env.get_full_name  (original key: qa)
    -- kind: closure_builder
    -- Reads GetFullName of a bundled instance.
    return function()
        local v449 = u446[1][1]
        return v449.GetFullName(v449)
    end
end
env.debug_info_function_check = function(u451, u452)
    -- env.debug_info_function_check  (original key: bb)
    -- kind: closure_builder
    -- Uses debug.info to validate a function identity.
    return function()
        return u452[1][1]["info"](2, "f\0")
    end
end
env.memo_band_md = function(p459, p460, p461, p462)
    -- env.memo_band_md  (original key: qd)
    -- kind: bitop
    -- Memoised bitwise AND over cache md; MBA-obfuscated formula.
    p459.memo_cache_md[p462] = -p459.bit_bnot(p459.bit_bor(p459.bit_bnot(p460), p459.bit_bnot(p461))) + (p459.bit_bnot(p459.bit_bxor(p460, p461)) + p460 + -p460 + p461 + -p459.bit_bnot(p460))
    return p459.memo_cache_md[p462]
end
env.remote_invoke_test = function(u463, u464)
    -- env.remote_invoke_test  (original key: La)
    -- kind: closure_builder
    -- Tests RemoteFunction invoke behaviour.
    -- u464[1][1] ~ Roblox Remote (used via InvokeServer)
    return function()
        local v466, v467, v468
        v466 = u464[1][1]["InvokeServer"]
        v467 = u464[2][1]["new"]
        v468 = "RemoteEvent"
        v467 = v467(v468)
        v466(v467, "TEST")
        return
    end
end
env.global_func_env_check = function(u469, u470)
    -- env.global_func_env_check  (original key: kb)
    -- kind: closure_builder
    -- Checks the environment of global functions.
    return function(...)
        local v472, v473, v474, v475
        v474 = { [3] = 1, [1] = nil }
        v474[2] = v474
        v472 = u470[5][1]
        v473 = u469:state_machine_definition_probe({ u470[3], u470[2] })
        v475 = u469:call_and_store({ v474, u470[4] })
        v472(v473, v475)
        v472 = v474[1]["getgenv"]
        if v472 then
            if v472 then
                if v472 then
                    u470[6][1](122)
                    return
                else
                    return
                end
            else
                if v474[1]["getfenv"] ~= u470[1][1] then
                    u470[6][1](122)
                    return
                else
                    return
                end
            end
        else
            v473 = v474[1]["print"]
            v475 = print
            v472 = v473 ~= v475
            if v472 then
                if v472 then
                    u470[6][1](122)
                    return
                else
                    return
                end
            else
                if v474[1]["getfenv"] ~= u470[1][1] then
                    u470[6][1](122)
                    return
                else
                    return
                end
            end
        end
    end
end
env.xor_string_decode_builder = function(u476, u477)
    -- env.xor_string_decode_builder  (original key: Rc)
    -- kind: closure_builder
    -- Builds a per-byte XOR string decoder with repeating key (bundle: char,byte,bxor).
    return function(p478, p479)
        local v482, v483, v484, v485, v487, v488, v489, v490
        v489 = 1
        v488 = #p478
        v487 = ""
        for v485 = 0, v488 - v489, 1 do
            v490 = u477[2][1]
            v488 = u477[1][1]
            v489 = u477[3][1]
            v483 = v485 + 1
            v482 = p478
            v490 = v490(v482, v483)
            v482 = u477[2][1]
            v484 = #p479 - v485 % #p479
            v483 = p479
            v482 = u476.box_values(v482(v483, v484))
            v489 = u476.box_values(v489(v490, u476.unbox_values(v482)))
            v488 = v488(u476.unbox_values(v489))
            v487 = v487 .. v488
        end
        return v487
    end
end
env.gravity_monitor = function(u491, u492)
    -- env.gravity_monitor  (original key: K)
    -- kind: closure_builder
    -- Monitors workspace gravity for anomalies.
    -- u492[5][1] ~ Roblox Workspace (used via gravity)
    -- u492[8][1] ~ table (used via insert)
    return function()
        local state = 92
        local v494, v495, v496, v497, v498, v499, v500, v501, v502
        -- de-flattened dispatcher: 30 states (5, 12, 28, 46, 61, 67, 75, 78, 89, 92, 95, 108, 112, 117, 127, 137, 164, 175, 180, 194, 200, 201, 212, 213, 224, 230, 240, 243, 246, 250)
        -- genuine detection loop (not a linear chain); entry state 92
        -- firing order (state -> successor; | = runtime branch):
        --   5->224|89, 12->213, 28->117|175, 46->137, 61->240, 67->46, 75->200|12, 78->230|67
        --   89->224, 92->194, 95->127, 108->ret, 112->5|108, 117->246, 127->212, 137->28|78
        --   164->180, 175->250, 180->67, 194->201, 200->164, 201->75|180, 212->112, 213->180
        --   224->61|212, 230->243, 240->212|175, 243->95, 246->78, 250->78
        -- loop back-edge(s): 240->212, 250->78, 224->212, 78->67; return state(s): 108
        while true do
            if state == 5 then
                v500 = 200
                v497 = u492[5][1]["gravity"]
                v496 = v500 < v497
                if v496 then
                    state = 224
                else
                    state = 89
                end
            elseif state == 12 then
                v495 = "Unknown."
                state = 213
                v494 = u492[4][1]
            elseif state == 28 then
                if v502 then
                    state = 117
                else
                    state = 175
                end
            elseif state == 46 then
                state = 137
                v500 = { [3] = 1, [1] = v500 }
                v500[2] = v500
                v501 = u492[3][1]
                v502 = u491:signal_connect_wrapper({ u492[2], v496, u492[4], v497, u492[1], u492[10], v500, u492[9], u492[3] })
            elseif state == 61 then
                v497 = "Unauthorized action. [0x8]"
                state = 240
                v496 = u492[4][1]
            elseif state == 67 then
                v500 = "RBXScriptSignal"
                v496 = { [3] = 1, [1] = u492[5][1] }
                v496[2] = v496
                state = 46
                v497 = { [3] = 1, [1] = "Changed" }
                v497[2] = v497
            elseif state == 75 then
                if v502 then
                    state = 200
                else
                    state = 12
                end
            elseif state == 78 then
                if v498 <= v499 then
                    state = 230
                else
                    state = 67
                end
            elseif state == 89 then
                v500 = 190
                state = 224
                v497 = u492[5][1]["gravity"]
                v496 = v497 < v500
            elseif state == 92 then
                v496 = { [3] = 1, [1] = u492[5][1] }
                v496[2] = v496
                v497 = { [3] = 1, [1] = "Gravity" }
                state = 194
                v497[2] = v497
                v500 = { [3] = 1, [1] = "number" }
                v500[2] = v500
            elseif state == 95 then
                state = 127
            elseif state == 108 then
                return
            elseif state == 112 then
                v496 = v496()
                if v496 then
                    state = 5
                else
                    state = 108
                end
            elseif state == 117 then
                state = 246
                v494 = u492[4][1]
                v495 = v502
            elseif state == 127 then
                state = 212
                v496(v497, v500)
            elseif state == 137 then
                v501, v502 = v501(v502)
                v494 = not v501
                if v494 then
                    state = 28
                else
                    state = 78
                end
            elseif state == 164 then
                state = 180
                v494(v495)
            elseif state == 175 then
                state = 250
                v495 = "Unknown."
                v494 = u492[4][1]
            elseif state == 180 then
                state = 67
            elseif state == 194 then
                state = 201
                v502 = u491:signal_connect_wrapper({ u492[2], v496, u492[4], v497, u492[1], u492[10], v500, u492[9], u492[3] })
                v501 = u492[3][1]
                v498 = 0
                v499 = 40
            elseif state == 200 then
                state = 164
                v494 = u492[4][1]
                v495 = v502
            elseif state == 201 then
                v501, v502 = v501(v502)
                v494 = not v501
                if v494 then
                    state = 75
                else
                    state = 180
                end
            elseif state == 212 then
                v497 = u492[6][1]
                state = 112
                v496 = v497["wait"]
                v498 = 115
                v499 = 179
            elseif state == 213 then
                state = 180
                v494(v495)
            elseif state == 224 then
                if v496 then
                    state = 61
                else
                    state = 212
                end
            elseif state == 230 then
                state = 243
                v496 = u492[8][1]["insert"]
                v500 = u492[7][1]
                v497 = u492[11][1]
                v501 = "SkibidiTamper"
            elseif state == 240 then
                v496(v497)
                if v498 <= v499 then
                    state = 212
                else
                    state = 175
                end
            elseif state == 243 then
                state = 95
                v500 = v500(v501)
            elseif state == 246 then
                state = 78
                v494(v495)
            elseif state == 250 then
                state = 78
                v494(v495)
            end
        end
    end
end
env.coroutine_tostring_check = function(u507, u508)
    -- env.coroutine_tostring_check  (original key: jb)
    -- kind: closure_builder
    -- Checks coroutine tostring identity.
    return function(...)
        local v510, v511, v512, v513, v514, v515, v516
        v516 = { [3] = 1, [1] = {} }
        v516[2] = v516
        v511 = u507:wait_tostring_probe({ u508[3] })
        v514 = u508[1][1]
        v515 = v516[1]
        v510 = {}
        local v517 = "__tostring"
        v510[v517] = v511
        v512 = 209
        v513 = 210
        v514(v515, v510)
        v514 = u508[2][1]
        v515 = u507:tostring_wrapper({ v516 })
        v514, v515 = v514(v515)
        if v514 then
            u508[4][1]("Invalid metamethod behavior. [0x1]")
            if v512 <= v513 then
                v512 = 238
                v513 = 247
                if v515 ~= "thread is not yieldable" then
                    while true do
                        u508[4][1]("Invalid metamethod behavior. [0x2]")
                        if v513 < v512 then

                        else
                            return
                        end
                    end
                end
            else
                while true do
                    u508[4][1]("Invalid metamethod behavior. [0x2]")
                    if v513 < v512 then

                    else
                        return
                    end
                end
            end
        else
            v512 = 238
            v513 = 247
            if v515 ~= "thread is not yieldable" then
                while true do
                    u508[4][1]("Invalid metamethod behavior. [0x2]")
                    if v513 < v512 then

                    else
                        return
                    end
                end
            end
        end
        return
    end
end
env.call_marker_method = function(u518, u519)
    -- env.call_marker_method  (original key: ab)
    -- kind: closure_builder
    -- Invokes a marker method on a bundled instance.
    return function()
        local v522 = u519[1][1]
        v522.____(v522)
    end
end
env.set_keyed_flag = function(u523, u524)
    -- env.set_keyed_flag  (original key: N)
    -- kind: closure_builder
    -- Sets a flag under a keyed index in a bundled table.
    return function(p525)
        if p525 then
            u524[1][1][p525] = true
            return
        else
            return
        end
    end
end
env.global_env_probe = function(u527, u528)
    -- env.global_env_probe  (original key: Vb)
    -- kind: closure_builder
    -- Probes the global environment for tampering.
    -- u528[1][1] ~ task (used via wait)
    return function()
        local v530, v531
        while true do
            v530 = u528[1][1]["wait"]
            v531 = 5
            v530 = v530(v531)
            if v530 then
                _G = nil
                v530 = _G
                shared = nil
                if v530 then

                else
                    v530 = shared
                end
                if v530 then
                    u528[2][1]("_G")
                end
            else
                return
            end
        end
    end
end
env.clear_marker_field = function(u532, u533)
    -- env.clear_marker_field  (original key: Ya)
    -- kind: closure_builder
    -- Clears a marker/flag field on a bundled table.
    return function()
        u533[1][1]["____"] = nil
    end
end
env.noop_xb = function()

end
env.trip_assert_false = function()
    -- env.trip_assert_false  (original key: bc)
    -- kind: wrapper
    -- Tripwire: asserts a condition expected to be false.
    assert(false)
end
env.set_flag_true_ub = function(p539, u540)
    -- env.set_flag_true_ub  (original key: ub)
    -- kind: closure_builder
    -- Sets a boolean flag field to true.
    return function()
        u540[1][1] = true
    end
end
env.index_fresh_table_key = function(p541, u542)
    -- env.index_fresh_table_key  (original key: tb)
    -- kind: wrapper
    -- Indexes a freshly created table key.
    return function()
        return u542[1][1][{}]
    end
end
env.walkspeed_change_monitor = function(u543, u544)
    -- env.walkspeed_change_monitor  (original key: p)
    -- kind: closure_builder
    -- Monitors WalkSpeed changes over time.
    -- u544[5][1] ~ table (used via insert)
    -- u544[7][1] ~ Roblox Player (used via CharacterAdded)
    return function()
        local v546, v547, v548, v549
        v549 = u544[5][1]["insert"]
        v548 = "WalkSpeedChange"
        v547 = u544[2][1]
        v546 = u544[3][1]
        v547 = v547(v548)
        v549(v546, v547)
        v549 = { [3] = 1, [1] = u543:humanoid_property_monitor({ u544[4], u544[1], u544[10], u544[9], u544[8], u544[6] }) }
        v549[2] = v549
        v547 = u544[7][1]["CharacterAdded"]
        v548 = u543:call_with_arg({ v549 })
        v547.Connect(v547, v548)
        return
    end
end
env.memo_bxor_gd = function(p550, p551, p552, p553)
    -- env.memo_bxor_gd  (original key: jd)
    -- kind: bitop
    -- Memoised bitwise XOR over cache gd; MBA-obfuscated formula.
    p550.memo_cache_gd[p553] = -p552 + (2 * p550.bit_band(p550.bit_bnot(p551), p552) + (-p552 + p551) + p552)
    return p550.memo_cache_gd[p553]
end
env.metamethod_hook_detection = function(u554, u555)
    -- env.metamethod_hook_detection  (original key: Wa)
    -- kind: closure_builder
    -- Detects metamethod hooking on instances.
    -- u555[20][1] ~ task (used via spawn, wait)
    return function()
        local function read_metamethod_sentinel()
            return u555[14][1]["____"]
        end
        local function call_metamethod_sentinel()
            local v522 = u555[14][1]
            v522.____(v522)
        end
        local function check_gcinfo_hook()
            local v1362, v1363, v1364, v1365
            while true do
                v1362 = u555[20][1]["wait"]
                v1365 = 10
                v1362 = v1362(v1365)
                if v1362 then
                    v1362 = u555[21][1]
                    v1362 = v1362()
                    v1365 = u555[21][1]
                    v1365 = v1365()
                    if v1362 ~= v1365 then
                        u555[4][1]("nice gcinfo hook!")
                    end
                else
                    return
                end
            end
        end
        local function clear_metamethod_sentinel()
            u555[14][1]["____"] = nil
        end
        local function probe_caller_info_metamethod()
            return u555[12][1]["info"](2, "f\0")
        end
        local state = 192
        local v557, v558, v559, v560, v561, v562, v563, v564, v565, v566, v567
        -- de-flattened dispatcher: 37 states (0, 5, 7, 14, 15, 17, 18, 24, 39, 55, 68, 73, 77, 90, 98, 109, 111, 113, 118, 121, 125, 126, 127, 135, 143, 152, 153, 163, 192, 195, 198, 201, 202, 213, 217, 219, 255)
        -- genuine detection loop (not a linear chain); entry state 192
        -- firing order (state -> successor; | = runtime branch):
        --   0->163, 5->121, 7->ret, 14->135, 15->73|7, 17->153, 18->143, 24->5
        --   39->201, 55->14, 68->15, 73->118|77, 77->0|113, 90->195, 98->113, 109->213
        --   111->219, 113->152|153, 118->109, 121->125|143, 125->68, 126->17, 127->68, 135->198
        --   143->255|73, 152->126, 153->39, 163->98, 192->90, 195->217|143, 198->24, 201->127
        --   202->111, 213->77|153, 217->18, 219->55, 255->202
        -- loop back-edge(s): 127->68, 121->143; return state(s): 7
        while true do
            if state == 0 then
                state = 163
                v558 = "__index hook dete\0cted"
                v557 = u555[7][1]
            elseif state == 5 then
                state = 121
                v562 = u554.box_values(v562(v565, v566))
            elseif state == 7 then
                return
            elseif state == 14 then
                state = 135
                v561 = u554.box_values(v561(v562, v565))
            elseif state == 15 then
                v557 = v557(v558)
                if v557 then
                    state = 73
                else
                    state = 7
                end
            elseif state == 17 then
                state = 153
                v557(v558)
            elseif state == 18 then
                state = 143
                v563(v564)
            elseif state == 24 then
                state = 5
                v566 = probe_caller_info_metamethod
            elseif state == 39 then
                state = 201
                v557(v558)
                v557 = u555[20][1]["spawn"]
                v558 = u554:debug_timing_check({
                    u555[4],
                    u555[18],
                    u555[11],
                    u555[20],
                    u555[10],
                    u555[16],
                    u555[8],
                    u555[2],
                    u555[19],
                    u555[15],
                    u555[5],
                    u555[12],
                    u555[14],
                    u555[17],
                    u555[13],
                    u555[9],
                })
            elseif state == 55 then
                state = 14
                v565 = probe_caller_info_metamethod
            elseif state == 68 then
                state = 15
                v557 = u555[20][1]["wait"]
                v558 = 5
                v559 = 11
                v560 = 243
            elseif state == 73 then
                v557 = u555[19][1]
                if v557 ~= v563 then
                    state = 118
                else
                    state = 77
                end
            elseif state == 77 then
                v557 = u555[6][1]
                if v557 ~= v564 then
                    state = 0
                else
                    state = 113
                end
            elseif state == 90 then
                state = 195
                v564 = u554.box_values(v564(v567))
            elseif state == 98 then
                state = 113
                v557(v558)
            elseif state == 109 then
                state = 213
                v557(v558)
                v558 = "Metamethod mismatch. [0x4]"
                v557 = u555[4][1]
            elseif state == 111 then
                v567 = v567(v557, u554.unbox_values(v558))
                state = 219
                v563 = v567
            elseif state == 113 then
                v557 = u555[13][1]
                if v557 ~= v567 then
                    state = 152
                else
                    state = 153
                end
            elseif state == 118 then
                v558 = "__newindex hook dete\0cted"
                state = 109
                v557 = u555[7][1]
            elseif state == 121 then
                v567 = v558(v561, u554.unbox_values(v562))
                if v560 < v559 then
                    state = 125
                else
                    state = 143
                end
                v558 = v567
            elseif state == 125 then
                state = 68
            elseif state == 126 then
                v557(v558)
                v557 = u555[4][1]
                state = 17
                v558 = "Metamethod mismatch. [0x6]"
            elseif state == 127 then
                state = 68
                v557(v558)
            elseif state == 135 then
                v564 = v557(v558, u554.unbox_values(v561))
                state = 198
                v557 = v564
            elseif state == 143 then
                v557 = 2
                v564 = clear_metamethod_sentinel
                v567 = u555[1][1]
                v558 = u555[16][1]
                v562 = probe_caller_info_metamethod
                if v557 <= v559 then
                    state = 255
                else
                    state = 73
                end
                v561 = v564
            elseif state == 152 then
                v558 = "__namecall hook dete\0cted"
                state = 126
                v557 = u555[7][1]
            elseif state == 153 then
                state = 39
                v557 = u555[20][1]["spawn"]
                v558 = check_gcinfo_hook
            elseif state == 163 then
                v557(v558)
                v557 = u555[4][1]
                state = 98
                v558 = "Metamethod mismatch. [0x5]"
            elseif state == 192 then
                state = 90
                v564 = u555[3][1]
                v567 = u555[14][1]
                v563 = u555[5][1]
                v559 = 194
            elseif state == 195 then
                v563 = v563(u554.unbox_values(v564))
                v564 = "string"
                if v563 ~= v564 then
                    state = 217
                else
                    state = 143
                end
            elseif state == 198 then
                v565 = call_metamethod_sentinel
                state = 24
                v562 = u555[16][1]
                v558 = u555[1][1]
                v557 = v565
                v559 = 192
                v560 = 180
                v561 = 2
            elseif state == 201 then
                state = 127
            elseif state == 202 then
                state = 111
                v558 = u554.box_values(v558(v561, v562))
            elseif state == 213 then
                v557(v558)
                if v559 < v560 then
                    state = 77
                else
                    state = 153
                end
            elseif state == 217 then
                state = 18
                v564 = "psa was so good that they didnt wanna env leak bro"
                v563 = u555[4][1]
            elseif state == 219 then
                v567 = read_metamethod_sentinel
                v557 = u555[1][1]
                v561 = u555[16][1]
                state = 55
                v562 = v567
                v558 = 2
            elseif state == 255 then
                state = 202
            end
        end
    end
end
env.bait_call_tsundere = function(u569, u570)
    -- env.bait_call_tsundere  (original key: Bb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u570[1][1]("Tsundere")
    end
end
env.install_permuted_names = function(p574, p575, p576, ...)
    -- env.install_permuted_names  (original key: Nc)
    -- kind: utility
    -- Named key: copies positional env fields into the permuted string keys (names[(100169*j+62871)%198]).
    local v578, v580, v581, v582
    v582 = #p575
    v578 = 1
    v581 = p574
    for v580 = 0, v582 - v578, 1 do
        local v584 = 1
        v581[p575[(100169 * v580 + 62871) % v582 + v584]] = v581[v580 + v584]
    end
    v580 = v581[p576]
    v578 = p574.box_values(...)
    return v580(v581, p574.unbox_values(v578))
end
env.xray_detection = function(u585, u586)
    -- env.xray_detection  (original key: Da)
    -- kind: closure_builder
    -- Detects xray-style transparency tampering.
    return function(p587)
        local v589, v590
        v589 = p587.find
        v590 = p587
        v589 = v589(v590, "LocalTransparencyModifier")
        if v589 then
            u586[1][1]("Nice xray.")
            return
        else
            return
        end
    end
end
env.invoke_with_game = function(u592, u593)
    -- env.invoke_with_game  (original key: Jb)
    -- kind: wrapper
    -- Invokes a bundled function passing the game object.
    return function()
        local v597 = {}
        u593[1][1](game, v597, 1)
    end
end
env.memo_bor_sd = function(p599, p600, p601, p602)
    -- env.memo_bor_sd  (original key: wd)
    -- kind: bitop
    -- Memoised bitwise OR over cache sd; MBA-obfuscated formula.
    p599.memo_cache_sd[p602] = p599.bit_band(p599.bit_bnot(p601), p600) + p601
    return p599.memo_cache_sd[p602]
end
env.http_request_internal = function(u603, u604)
    -- env.http_request_internal  (original key: Db)
    -- kind: closure_builder
    -- Performs an internal HTTP request.
    return function()
        local v606, v607, v608, v609, v610
        v606 = u604[1][1]
        v609 = "HttpService"
        v608 = u604[2][1]
        v607 = v608.GetService
        v607 = v607(v608, v609)
        v608 = "RequestInternal"
        v609 = u604[2][1]
        v610 = {}
        v606(v607, v608, v609, v610)
        return
    end
end
env.call_and_store = function(u611, u612)
    -- env.call_and_store  (original key: Rb)
    -- kind: wrapper
    -- Calls a bundled function and stores its result.
    return function()
        local v616 = u612[2][1](2)
        u612[1][1] = v616
    end
end
env.workspace_assign_bait = function(u617, u618)
    -- env.workspace_assign_bait  (original key: Hb)
    -- kind: closure_builder
    -- Assigns to workspace as a bait/assignment probe.
    -- u618[1][1] ~ Roblox Workspace (used via Workspace)
    return function()
        u618[1][1]["Workspace"] = u618[2][1]
    end
end
env.noop_x = function()

end
env.jumppower_change_check = function(u621, u622)
    -- env.jumppower_change_check  (original key: aa)
    -- kind: closure_builder
    -- Checks JumpPower against expected bounds.
    -- u622[1][1] ~ Roblox Humanoid (used via JumpPower, jumppower)
    return function()
        local v624, v625, v626, v627
        while true do
            local v628 = u622[1][1]
            if v628["jumpPower"] ~= v628["JumpPower"] then
                u622[3][1]("Nice change. [0x1]")
            end
            if u622[1][1]["jumppower"] ~= nil then
                u622[3][1]("Nice change. [0x3]")
            end
            v626 = 233
            v627 = 102
            if 50 < u622[1][1]["JumpPower"] then
                u622[3][1]("Unauthorized action [0x4]")
                if v626 < v627 then

                else
                    break
                end
            else
                break
            end
        end
        v625 = u621:set_jumppower_35({ u622[1] })
        u622[2][1](v625)
        return
    end
end
env.noclip_detection = function(u629, u630)
    -- env.noclip_detection  (original key: y)
    -- kind: closure_builder
    -- Detects noclip-style movement anomalies.
    -- u630[1][1] ~ Roblox Player (used via Character, character, Name)
    -- u630[4][1] ~ task (used via wait)
    return function()
        local function check_humanoid_health_noclip()
            local v807, v808, v809
            v809 = workspace
            v808 = u630[1][1]["Name"]
            v807 = v809[v808]
            if v807 then
                v808 = workspace
                v809 = v808[u630[1][1]["Name"]]
                v807 = v809["HumanoidRootPart"]
                if v807 then
                    v808 = workspace
                    v809 = v808[u630[1][1]["Name"]]
                    v807 = v809["Humanoid"]
                    if v807 then
                        if 0 < workspace[u630[1][1]["Name"]]["Humanoid"]["Health"] then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    else
                        if v807 then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    end
                else
                    if v807 then
                        if 0 < workspace[u630[1][1]["Name"]]["Humanoid"]["Health"] then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    else
                        if v807 then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    end
                end
            else
                if v807 then
                    v808 = workspace
                    v809 = v808[u630[1][1]["Name"]]
                    v807 = v809["Humanoid"]
                    if v807 then
                        if 0 < workspace[u630[1][1]["Name"]]["Humanoid"]["Health"] then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    else
                        if v807 then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    end
                else
                    if v807 then
                        if 0 < workspace[u630[1][1]["Name"]]["Humanoid"]["Health"] then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    else
                        if v807 then
                            u630[8][1]("DONT LIE TO ME.")
                            return
                        else
                            return
                        end
                    end
                end
            end
        end
        local state = 41
        local v632, v633
        local function read_can_collide()
            return v633[1]["CanCollide"]
        end
        local v634 = nil
        local function probe_can_collide_write()
            local v781 = v634[1]
            v781["CanCollide"] = v781["CanCollide"]
        end
        local v635, v636, v637, v638, v639, v640, v641, v642, v643, v644, v645, v646, v647, v648, v649, v650
        -- de-flattened dispatcher: 72 states (0, 5, 7, 9, 12, 17, 28, 31, 34, 36, 37, 41, 47, 55, 56, 57, 58, 59, 64, 65, 66, 71, 74, 75, 77, 80, 81, 82, 83, 88, 89, 91, 93, 103, 107, 119, 124, 126, 127, 133, 134, 139, 147, 148, 149, 150, 151, 156, 157, 162, 166, 168, 172, 181, 195, 196, 199, 203, 209, 229, 230, 231, 236, 243, 244, 245, 246, 248, 249, 250, 252, 255)
        -- genuine detection loop (not a linear chain); entry state 41
        -- firing order (state -> successor; | = runtime branch):
        --   0->64|148, 5->181, 7->172, 9->119, 12->93|250, 17->134, 28->231|37, 31->248|243
        --   34->195, 36->ret, 37->157, 41->17, 47->66, 55->196|36, 56->151, 57->58
        --   58->245, 59->82, 64->150, 65->64|89, 66->71, 71->162|148, 74->236|7, 75->230
        --   77->244, 80->107, 81->133, 82->55, 83->77, 88->83, 89->82, 91->246
        --   93->250, 103->147, 107->34|255, 119->74|230, 124->59, 126->203|249, 127->9, 133->209
        --   134->89, 139->231|37, 147->156, 148->81|209, 149->103, 150->126|181, 151->139, 156->82
        --   157->127|252, 162->0, 166->28, 168->149|147, 172->230, 181->57, 195->255, 196->166|168
        --   199->37|181, 203->5, 209->124, 229->246|81, 230->65, 231->88, 236->75, 243->91
        --   244->47, 245->31|246, 246->80|41, 248->229, 249->199, 250->127|139, 252->12, 255->56|139
        -- loop back-edge(s): 139->231, 65->64, 65->89, 250->139, 246->41, 59->82, 156->82; return state(s): 36
        while true do
            if state == 0 then
                v634(v638)
                if v643 <= v644 then
                    state = 64
                else
                    state = 148
                end
            elseif state == 5 then
                state = 181
                v641(v642)
            elseif state == 7 then
                state = 172
                v641 = u630[8][1]
                v642 = "Unknown."
            elseif state == 9 then
                state = 119
                v645 = u629:signal_connect_wrapper({ u630[12], v638, u630[8], v640, u630[11], u630[7], v639, u630[6], u630[10] })
                v648 = u630[10][1]
            elseif state == 12 then
                v638 = v638(v640, v639)
                if v638 then
                    state = 93
                else
                    state = 250
                end
            elseif state == 17 then
                state = 134
                v633 = v633(v636)
            elseif state == 28 then
                local v654, v655, v656 = v632(v633)
                local v657
                v632, v633, v657 = u629.generic_iterator(v654, v655, v656)
                v636, v634 = v632(v633, v657)
                if v636 == nil then
                    state = 231
                else
                    state = 37
                end
                v637 = v636
            elseif state == 31 then
                if v645 then
                    state = 248
                else
                    state = 243
                end
            elseif state == 34 then
                state = 195
                v640 = "Mismatch [0xN]"
                v638 = u630[8][1]
            elseif state == 36 then
                return
            elseif state == 37 then
                state = 157
                v634 = { [3] = 1, [1] = v634 }
                v634[2] = v634
                v639 = v634[1]
                v638 = table["insert"]
                v640 = v635
            elseif state == 41 then
                state = 17
                v636 = "NoclipDtc"
                v632 = u630[3][1]
                v635 = table["insert"]
                v633 = u630[2][1]
            elseif state == 47 then
                state = 66
                v636 = v636(v637, v634, v638)
                v632["Size"] = v636
            elseif state == 55 then
                v632 = v632(v633)
                if v632 then
                    state = 196
                else
                    state = 36
                end
            elseif state == 56 then
                v640 = "Unauthorized action [0x1]"
                state = 151
                v638 = u630[8][1]
            elseif state == 57 then
                v639 = "string"
                v638 = { [3] = 1, [1] = v634[1] }
                v638[2] = v638
                state = 58
                v640 = { [3] = 1, [1] = "Name" }
                v640[2] = v640
            elseif state == 58 then
                v639 = { [3] = 1, [1] = v639 }
                state = 245
                v639[2] = v639
                v648 = u630[10][1]
                v645 = u629:signal_connect_wrapper({ u630[12], v638, u630[8], v640, u630[11], u630[7], v639, u630[6], u630[10] })
            elseif state == 59 then
                state = 82
                v634(v638)
            elseif state == 64 then
                state = 150
                v639 = { [3] = 1, [1] = v639 }
                v639[2] = v639
                v648 = u630[10][1]
                v645 = u629:signal_connect_wrapper({ u630[12], v638, u630[8], v640, u630[11], u630[7], v639, u630[6], u630[10] })
                v646 = 151
                v647 = 27
            elseif state == 65 then
                v639 = "string"
                v638 = { [3] = 1, [1] = v634[1] }
                v638[2] = v638
                v640 = { [3] = 1, [1] = "ClassName" }
                v640[2] = v640
                if v646 < v647 then
                    state = 64
                else
                    state = 89
                end
                v649 = 40
                v650 = 251
            elseif state == 66 then
                v632["Name"] = "Balls"
                state = 71
                v637 = read_can_collide
                v636 = u630[10][1]
            elseif state == 71 then
                v636, v637 = v636(v637)
                v638 = v632["CanCollide"]
                v634 = not v638
                if v634 then
                    state = 162
                else
                    state = 148
                end
            elseif state == 74 then
                if v645 then
                    state = 236
                else
                    state = 7
                end
            elseif state == 75 then
                state = 230
                v641(v642)
            elseif state == 77 then
                v633 = { [3] = 1, [1] = v633(v636) }
                state = 244
                v633[2] = v633
                v636 = true
                v632["CanCollide"] = v636
            elseif state == 80 then
                state = 107
                v638 = u630[10][1]
                v640 = probe_can_collide_write
            elseif state == 81 then
                v634 = u630[8][1]
                state = 133
                v638 = "Nice noclip bypass! [0x998]"
            elseif state == 82 then
                state = 55
                v632 = u630[4][1]["wait"]
                v643 = 5
                v644 = 5
                v633 = 5
            elseif state == 83 then
                state = 77
                v636 = "Humanoid"
                v633 = Instance["new"]
            elseif state == 88 then
                state = 83
                v632 = v632(v633, v636)
            elseif state == 89 then
                state = 82
                v632 = {}
                v635 = v632
            elseif state == 91 then
                state = 246
                v641(v642)
            elseif state == 93 then
                state = 250
                v639 = "Head"
                v640 = v634[1]["Name"]
                v638 = v640 == v639
            elseif state == 103 then
                state = 147
                v632(v633)
            elseif state == 107 then
                v638(v640)
                v638 = v634[1]["canCollide"]
                v640 = v634[1]["CanCollide"]
                if v638 ~= v640 then
                    state = 34
                else
                    state = 255
                end
            elseif state == 119 then
                v648, v645 = v648(v645)
                v641 = not v648
                if v641 then
                    state = 74
                else
                    state = 230
                end
            elseif state == 124 then
                state = 59
                v634(v638)
                v638 = v633[1]
                v634 = v633[1].Destroy
            elseif state == 126 then
                if v645 then
                    state = 203
                else
                    state = 249
                end
            elseif state == 127 then
                v638 = { [3] = 1, [1] = v634[1] }
                v638[2] = v638
                v640 = { [3] = 1, [1] = "CanCollide" }
                state = 9
                v640[2] = v640
                v639 = { [3] = 1, [1] = "boolean" }
                v639[2] = v639
                v646 = 173
                v647 = 209
            elseif state == 133 then
                state = 209
                v634(v638)
            elseif state == 134 then
                state = 89
                v635(v632, v633)
            elseif state == 139 then
                v636, v634 = v632(v633, v636)
                if v636 == nil then
                    state = 231
                else
                    state = 37
                end
                v637 = v636
            elseif state == 147 then
                state = 156
                v632 = u630[10][1]
                v633 = check_humanoid_health_noclip
            elseif state == 148 then
                if v636 then
                    state = 81
                else
                    state = 209
                end
            elseif state == 149 then
                v633 = "STOP LYING TO ME."
                state = 103
                v632 = u630[8][1]
            elseif state == 150 then
                v648, v645 = v648(v645)
                v641 = not v648
                if v641 then
                    state = 126
                else
                    state = 181
                end
            elseif state == 151 then
                state = 139
                v638(v640)
            elseif state == 156 then
                state = 82
                v632(v633)
            elseif state == 157 then
                v638(v640, v639)
                v639 = "BasePart"
                if v644 < v643 then
                    state = 127
                else
                    state = 252
                end
            elseif state == 162 then
                state = 0
                v634 = u630[8][1]
                v638 = "Nice noclip bypass! [0x999]"
            elseif state == 166 then
                state = 28
                v633 = u630[1][1]["Character"]
                v632 = v633.GetChildren
            elseif state == 168 then
                v633 = nil
                v632 = u630[1][1]["character"]
                if v632 ~= v633 then
                    state = 149
                else
                    state = 147
                end
            elseif state == 172 then
                state = 230
                v641(v642)
            elseif state == 181 then
                state = 57
                v646 = 54
                v647 = 69
            elseif state == 195 then
                state = 255
                v638(v640)
            elseif state == 196 then
                v632 = u630[1][1]["Character"]
                v633 = nil
                if v632 ~= v633 then
                    state = 166
                else
                    state = 168
                end
            elseif state == 199 then
                v641(v642)
                if v646 <= v647 then
                    state = 37
                else
                    state = 181
                end
            elseif state == 203 then
                state = 5
                v641 = u630[8][1]
                v642 = v645
            elseif state == 209 then
                state = 124
                v634 = v632.Destroy
                v638 = v632
            elseif state == 229 then
                v641(v642)
                if v649 <= v650 then
                    state = 246
                else
                    state = 81
                end
            elseif state == 230 then
                state = 65
            elseif state == 231 then
                v633 = "Part"
                v632 = Instance["new"]
                state = 88
                v636 = u630[1][1]["Character"]
                v643 = 149
                v644 = 124
            elseif state == 236 then
                state = 75
                v641 = u630[8][1]
                v642 = v645
            elseif state == 243 then
                state = 91
                v641 = u630[8][1]
                v642 = "Unknown."
            elseif state == 244 then
                state = 47
                v634 = 0
                v636 = Vector3["new"]
                v638 = 0
                v637 = 0
                local v664 = 0
                v638 = 0
                v664 = 0
            elseif state == 245 then
                v648, v645 = v648(v645)
                v641 = not v648
                if v641 then
                    state = 31
                else
                    state = 246
                end
            elseif state == 246 then
                if v646 < v647 then
                    state = 80
                else
                    state = 41
                end
            elseif state == 248 then
                v641 = u630[8][1]
                state = 229
                v642 = v645
            elseif state == 249 then
                state = 199
                v642 = "Unknown."
                v641 = u630[8][1]
            elseif state == 250 then
                if v638 then
                    state = 127
                else
                    state = 139
                end
            elseif state == 252 then
                v640 = v634[1]
                state = 12
                v638 = v634[1].IsA
            elseif state == 255 then
                v640 = true
                v638 = v634[1]["CanCollide"]
                if v638 ~= v640 then
                    state = 56
                else
                    state = 139
                end
            end
        end
    end
end
env.string_byte_iterator = function(u667, u668)
    -- env.string_byte_iterator  (original key: E)
    -- kind: closure_builder
    -- Iterates string bytes (bundle: string library).
    -- u668[1][1] ~ string (used via char, byte, gmatch)
    return function(p669)
        local v671, v672, v673, v674, v675, v676, v677, v678, v679
        v672 = u668[1][1]["gmatch"]
        v673 = p669
        v674 = "."
        v675 = ""
        local v680, v681, v682 = v672(v673, v674)
        local v683
        v672, v673, v683 = u667.generic_iterator(v680, v681, v682)
        v678 = v672(v673, v683)
        v674 = v678
        if v678 == nil then

        else
            while true do
                v676 = u668[1][1]["byte"]
                v671 = v678
                v677 = 1
                v676 = v676(v671, v677)
                v677 = 100
                v671 = v676 + v677
                v677 = u668[1][1]["char"]
                v679 = v671
                v677 = v677(v679)
                v675 = v675 .. v677
                v678 = v672(v673, v674)
                v674 = v678
                if v678 == nil then
                    return v675
                end
            end
        end
        return v675
    end
end
env.bait_call_destroy = function(u685, u686)
    -- env.bait_call_destroy  (original key: Gc)
    -- kind: closure_builder
    -- Builder invoking a bundled Destroy-style method as a bait probe.
    return function()
        u686[1][1]("no destroy pls.. [-0x38F1A4]")
    end
end
env.state_machine_definition_probe = function(u690, u691)
    -- env.state_machine_definition_probe  (original key: Sb)
    -- kind: closure_builder
    -- Probes a state-machine definition table.
    return function()
        -- forwarder: calls u691[1][1] with its arguments
        return u691[1][1](u691[2][1]["new"]("StateMachineTransitionDefinition"))
    end
end
env.memo_bor_ed = function(p698, p699, p700, p701)
    -- env.memo_bor_ed  (original key: Gd)
    -- kind: bitop
    -- Memoised bitwise OR over cache Ed; MBA-obfuscated formula.
    p698.memo_cache_ed[p701] = -p698.bit_band(p699, p700) + p699 + -p700 + 2 * p700
    return p698.memo_cache_ed[p701]
end
env.clicked_object_check = function(u702, u703)
    -- env.clicked_object_check  (original key: qc)
    -- kind: closure_builder
    -- Checks the object last clicked/activated.
    -- u703[5][1] ~ task (used via wait)
    return function()
        local v705, v706
        u703[5][1]["wait"](0.05)
        v706 = u703[3][1]["Clicked"]
        v706 = v706()
        if not v706 then
            v706 = 1
            u703[2][1] = u703[2][1] + v706
            if v706 <= u703[2][1] then
                u703[4][1]("Unidentified object. [0x1]")
                return
            else
                u703[1][1] = false
                return
            end
        else
            while true do
                v705 = 0
                u703[2][1] = 0
                if 128 <= v705 then

                else
                    u703[1][1] = false
                    return
                end
            end
        end
    end
end
env.blacklisted_method_check = function(u708, u709)
    -- env.blacklisted_method_check  (original key: Ca)
    -- kind: closure_builder
    -- Checks for blacklisted method presence/usage.
    return function()
        local v711, v712
        v712 = u709[1][1]
        v712 = v712(u709[3][1])
        if not v712 then
            u709[2][1]("Blacklisted method. [0x1]")
            return
        else
            return
        end
    end
end
env.memo_mul_ed = function(p714, p715, p716, p717)
    -- env.memo_mul_ed  (original key: Hd)
    -- kind: bitop
    -- Memoised multiply over cache Ed; MBA-obfuscated formula.
    p714.memo_cache_ed[p717] = p715 + (p716 + (p714.bit_band(p714.bit_bnot(p715), p716) * p714.bit_band(p714.bit_bnot(p716), p715) + (-(p714.bit_band(p714.bit_band(p714.bit_bnot(p716), p715), p714.bit_bxor(p714.bit_bnot(p715), p714.bit_bnot(p716))) * p714.bit_band(p714.bit_bnot(p715), p716)) + -p714.bit_bxor(p714.bit_bxor(p715, p716), p715) + -(p714.bit_band(p714.bit_band(p714.bit_bnot(p715), p716), p714.bit_bnot(p714.bit_band(p715, p716))) * p714.bit_band(p714.bit_band(p714.bit_bnot(p716), p715), p714.bit_bxor(p714.bit_bnot(p715), p714.bit_bnot(p716)))) + p714.bit_band(p715, p716) * p714.bit_bor(p715, p716) + -p715 + 2 * (p714.bit_band(p714.bit_band(p714.bit_bnot(p716), p715), p714.bit_bxor(p714.bit_bnot(p715), p714.bit_bnot(p716))) * p714.bit_band(p714.bit_bnot(p715), p716)))))
    return p714.memo_cache_ed[p717]
end
env.memo_cache_ed = {}
env.debug_info_source_check = function(u718, u719)
    -- env.debug_info_source_check  (original key: o)
    -- kind: closure_builder
    -- Uses debug.info to check function source legitimacy.
    return function(p720)
        local v722, v723, v724, v725
        v723 = u719[1][1]["info"]
        v724 = p720
        v725 = "s"
        v723 = v723(v724, v725)
        v724 = "[C]"
        v722 = v723 == v724
        if v722 then
            return v722
        else
            v723 = u719[1][1]["info"]
            v724 = p720
            v725 = "s"
            v723 = v723(v724, v725)
            v724 = "=[C]"
            v722 = v723 == v724
            return v722
        end
    end
end
env.set_flag_true_sc = function(p726, u727)
    -- env.set_flag_true_sc  (original key: sc)
    -- kind: closure_builder
    -- Sets a boolean flag field to true.
    return function()
        u727[1][1] = true
    end
end
env.box_values = function(...)
    -- env.box_values  (original key: h)
    -- kind: utility
    -- Named key: wraps varargs into a holder table { {...}, select("#",...) } for bundle indirection.
    return { { ... }, select("#", ...) }
end
env.localscript_spawn_check = function(u728, u729)
    -- env.localscript_spawn_check  (original key: Ec)
    -- kind: closure_builder
    -- Checks LocalScript spawning behaviour.
    -- u729[5][1] ~ task (used via wait)
    return function()
        local function check_localscript_children()
            local v1576, v1577, v1578, v1579, v1580, v1581, v1582, v1583, v1584, v1585
            local function assign_generated_name()
                local v1371 = v1585[1]
                local v1372 = u729[1][1]()
                v1371["Name"] = v1372
            end
            v1581 = u729[2][1]
            v1580 = v1581.GetChildren
            local v1586, v1587, v1588 = v1580(v1581)
            local v1589
            v1580, v1581, v1589 = u728.generic_iterator(v1586, v1587, v1588)
            v1584, v1585 = v1580(v1581, v1589)
            if v1584 == nil then

            else
                while true do
                    v1585 = { [3] = 1, [1] = v1585 }
                    v1585[2] = v1585
                    v1583 = "LocalScript"
                    v1577 = v1585[1].IsA
                    v1582 = v1585[1]
                    v1578 = 47
                    v1579 = 253
                    v1577 = v1577(v1582, v1583)
                    if not v1577 then
                        ypcall(assign_generated_name)
                        if v1578 < v1579 then
                            v1584, v1585 = v1580(v1581, v1584)
                            if v1584 == nil then
                                return
                            end
                        else
                            return
                        end
                    else
                        v1584, v1585 = v1580(v1581, v1584)
                        if v1584 == nil then
                            return
                        end
                    end
                end
            end
            return
        end
        local state = 195
        local v731, v732, v733, v734, v735, v736, v737, v738, v739, v740
        -- de-flattened dispatcher: 55 states (0, 4, 9, 11, 14, 15, 21, 27, 33, 36, 48, 61, 65, 69, 72, 77, 81, 85, 86, 92, 100, 107, 116, 120, 121, 123, 125, 132, 136, 138, 141, 142, 147, 150, 152, 156, 160, 161, 168, 172, 180, 181, 188, 195, 210, 217, 219, 220, 223, 235, 238, 240, 242, 243, 250)
        -- genuine detection loop (not a linear chain); entry state 195
        -- firing order (state -> successor; | = runtime branch):
        --   0->125, 4->36, 9->180|81, 11->242, 14->72, 15->27, 21->14, 27->223
        --   33->243, 36->9, 48->240, 61->77, 65->ret, 69->250, 72->15|238, 77->33
        --   81->48, 85->217, 86->235, 92->77|188, 100->81, 107->121, 116->219, 120->123
        --   121->85, 123->156, 125->181, 132->147, 136->168, 138->116, 141->11|65, 142->210
        --   147->86, 150->15, 152->107, 156->243|136, 160->120, 161->92, 168->69, 172->0
        --   180->100, 181->220, 188->132, 195->243, 210->172|21, 217->4|195, 219->21, 220->150
        --   223->161, 235->138, 238->160, 240->142|11, 242->152|180, 243->141, 250->61
        -- loop back-edge(s): 33->243, 72->15, 156->243, 240->11, 217->195; return state(s): 65
        while true do
            if state == 0 then
                state = 125
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 4 then
                state = 36
                v733 = v732
                v732 = v732.GenerateGUID
                v740 = false
                v736 = 93
                v737 = 74
            elseif state == 9 then
                v732 = v732(v733)
                v731["Name"] = v732
                if v734 < v735 then
                    state = 180
                else
                    state = 81
                end
            elseif state == 11 then
                state = 242
                v731 = u729[3][1]["new"]
                v733 = u729[2][1]
                v732 = "LocalScript"
            elseif state == 14 then
                state = 72
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 15 then
                state = 27
                v733 = v732
                v732 = v732.upper
            elseif state == 21 then
                v733 = u729[4][1]
                v732 = v733.GenerateGUID
                state = 14
                v740 = false
            elseif state == 27 then
                local v747 = v732(v733)
                v731["Name"] = v747
                state = 223
                v732 = "LocalScript"
                v731 = u729[3][1]["new"]
            elseif state == 33 then
                state = 243
                v731(v732)
            elseif state == 36 then
                state = 9
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 48 then
                state = 240
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 61 then
                local v745 = v732(v733)
                local v746 = "Name"
                state = 77
                v731[v746] = v745
                v732 = u729[5][1]
            elseif state == 65 then
                return
            elseif state == 69 then
                state = 250
                v733 = v732
                v732 = v732.GenerateGUID
            elseif state == 72 then
                v732 = v732(v733)
                v731["Name"] = v732
                if v735 < v734 then
                    state = 15
                else
                    state = 238
                end
            elseif state == 77 then
                state = 33
                v731 = v732["spawn"]
                v732 = check_localscript_children
            elseif state == 81 then
                state = 48
                v733 = v732
                v732 = v732.GenerateGUID
                v734 = 69
                v735 = 109
            elseif state == 85 then
                v732 = "LocalScript"
                v731 = u729[3][1]["new"]
                state = 217
                v733 = u729[2][1]
            elseif state == 86 then
                state = 235
                v731 = v731(v732, v733)
                v733 = u729[4][1]
                v732 = v733.GenerateGUID
                v740 = false
            elseif state == 92 then
                v733 = v732(v733, v740)
                v732 = v733.upper
                if v736 < v737 then
                    state = 77
                else
                    state = 188
                end
            elseif state == 100 then
                v731 = v731(v732, v733)
                state = 81
                v732 = u729[4][1]
                v740 = false
            elseif state == 107 then
                state = 121
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 116 then
                local v752 = "Name"
                state = 219
                v731[v752] = v732
                v731 = u729[3][1]["new"]
                v732 = "LocalScript"
                v733 = u729[2][1]
                v736 = 95
                v737 = 7
            elseif state == 120 then
                state = 123
                v733 = v732
                v732 = v732.GenerateGUID
                v740 = false
            elseif state == 121 then
                state = 85
                v732 = v732(v733)
                v731["Name"] = v732
            elseif state == 123 then
                state = 156
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 125 then
                local v754 = v732(v733)
                v731["Name"] = v754
                state = 181
                v732 = u729[3][1]
                v731 = v732["new"]
            elseif state == 132 then
                state = 147
                local v753 = v732(v733)
                v731["Name"] = v753
                v731 = u729[3][1]["new"]
                v733 = u729[2][1]
                v732 = "LocalScript"
            elseif state == 136 then
                state = 168
                v733 = u729[2][1]
                v731 = u729[3][1]["new"]
                v732 = "LocalScript"
            elseif state == 138 then
                state = 116
                v732 = v732(v733)
            elseif state == 141 then
                v731 = v731(v732)
                if v731 then
                    state = 11
                else
                    state = 65
                end
            elseif state == 142 then
                state = 210
                v731 = v732["new"]
                v733 = u729[2][1]
                v732 = "LocalScript"
            elseif state == 147 then
                state = 86
            elseif state == 150 then
                state = 15
                v732 = v732(v733, v740)
            elseif state == 152 then
                v733 = u729[4][1]
                state = 107
                v732 = v733.GenerateGUID
                v740 = false
                v734 = 134
                v735 = 233
                v736 = 43
                v737 = 182
            elseif state == 156 then
                v732 = v732(v733)
                v731["Name"] = v732
                if v736 <= v737 then
                    state = 243
                else
                    state = 136
                end
            elseif state == 160 then
                state = 120
                v731 = v731(v732, v733)
                v732 = u729[4][1]
            elseif state == 161 then
                v731 = v731(v732, v733)
                v733 = u729[4][1]
                v732 = v733.GenerateGUID
                state = 92
                v740 = false
            elseif state == 168 then
                state = 69
                v731 = v731(v732, v733)
                v732 = u729[4][1]
                v740 = false
            elseif state == 172 then
                state = 0
                v736 = 167
                v737 = 61
            elseif state == 180 then
                state = 100
                v732 = "LocalScript"
                v733 = u729[2][1]
                v731 = u729[3][1]["new"]
            elseif state == 181 then
                state = 220
                v732 = "LocalScript"
                v733 = u729[2][1]
                v734 = 153
                v735 = 159
            elseif state == 188 then
                state = 132
            elseif state == 195 then
                state = 243
                v738 = 93
                v739 = 106
            elseif state == 210 then
                v731 = v731(v732, v733)
                v733 = u729[4][1]
                v732 = v733.GenerateGUID
                if v734 <= v735 then
                    state = 172
                else
                    state = 21
                end
                v740 = false
            elseif state == 217 then
                v731 = v731(v732, v733)
                v732 = u729[4][1]
                if v736 <= v737 then
                    state = 4
                else
                    state = 195
                end
            elseif state == 219 then
                state = 21
                v731 = v731(v732, v733)
            elseif state == 220 then
                v731 = v731(v732, v733)
                state = 150
                v733 = u729[4][1]
                v732 = v733.GenerateGUID
                v740 = false
            elseif state == 223 then
                state = 161
                v733 = u729[2][1]
            elseif state == 235 then
                state = 138
                v733 = v732(v733, v740)
                v732 = v733.upper
            elseif state == 238 then
                state = 160
                v732 = "LocalScript"
                v731 = u729[3][1]["new"]
                v733 = u729[2][1]
            elseif state == 240 then
                local v742 = v732(v733)
                v731["Name"] = v742
                v732 = u729[3][1]
                if v737 <= v736 then
                    state = 142
                else
                    state = 11
                end
            elseif state == 242 then
                v731 = v731(v732, v733)
                if v738 < v739 then
                    state = 152
                else
                    state = 180
                end
            elseif state == 243 then
                state = 141
                v731 = u729[5][1]["wait"]
                v732 = 5
            elseif state == 250 then
                state = 61
                v733 = v732(v733, v740)
                v732 = v733.upper
            end
        end
    end
end
env.walkspeed_change_check = function(u755, u756)
    -- env.walkspeed_change_check  (original key: _a)
    -- kind: closure_builder
    -- Checks WalkSpeed against expected bounds.
    -- u756[1][1] ~ Roblox Humanoid (used via WalkSpeed, walkspeed)
    return function()
        local v758, v759
        local v762 = u756[1][1]
        if v762["walkSpeed"] ~= v762["WalkSpeed"] then
            u756[3][1]("Nice change. [0x1]")
        end
        if 25 < u756[1][1]["WalkSpeed"] then
            while true do
                u756[3][1]("Unauthorized action [0x2]")
                if 253 < 95 then

                else
                    break
                end
            end
        end
        if u756[1][1]["walkspeed"] ~= nil then
            u756[3][1]("Nice change. [0x3]")
        end
        v759 = u755:set_walkspeed_16({ u756[1] })
        u756[2][1](v759)
        return
    end
end
env.memo_cache_yd = {}
env.bit_bxor = bit32.bxor
env.set_have_marker = function(u763, u764)
    -- env.set_have_marker  (original key: vb)
    -- kind: closure_builder
    -- Sets a have-marker flag field.
    return function()
        u764[1][1] = "have"
    end
end
env.kick_call_with_args = function(u766, u767)
    -- env.kick_call_with_args  (original key: cc)
    -- kind: closure_builder
    -- Builder that issues a kick passing extra arguments.
    return function()
        local v770 = u767[1][1]
        v770.Kick(v770, u767[2][1], "test")
    end
end
env.invoke_indexed_noargs = function(u773, u774)
    -- env.invoke_indexed_noargs  (original key: Jc)
    -- kind: wrapper
    -- Generic wrapper: invokes a bundled indexed function with no arguments.
    return function()
        local v776 = nil
        u774[1][1][u774[2][1]]()
    end
end
env.cancollide_touch_bait = function(u779, u780)
    -- env.cancollide_touch_bait  (original key: Qa)
    -- kind: closure_builder
    -- CanCollide/Touch related assignment bait probe.
    return function()
        local v781 = u780[1][1]
        v781["CanCollide"] = v781["CanCollide"]
    end
end
env.memo_add3_xorkey_md = function(p783, p784, p785, p786, p787)
    -- env.memo_add3_xorkey_md  (original key: rd)
    -- kind: bitop
    -- Memoised sum of three constant-key XORs (26237,11071,22956) over cache md.
    p783.memo_cache_md[p787] = p783.bit_bxor(22956, p786) + (2 * p783.bit_bxor(11071, p785) + -p783.bit_bnot(p783.bit_bxor(26237, p784)) + p783.bit_bnot(p783.bit_bxor(11071, p785)))
    return p783.memo_cache_md[p787]
end
env.generic_for_iterator = function(u788, u789)
    -- env.generic_for_iterator  (original key: Ua)
    -- kind: closure_builder
    -- Provides a generic-for iterator over a bundled collection.
    return function()
        local state = 66
        local v791, v792, v793, v794, v795, v796, v797, v798, v799
        -- de-flattened dispatcher: 26 states (3, 6, 22, 26, 33, 37, 66, 72, 76, 78, 97, 98, 102, 103, 120, 140, 143, 163, 197, 212, 217, 218, 224, 228, 244, 246)
        -- genuine detection loop (not a linear chain); entry state 66
        -- firing order (state -> successor; | = runtime branch):
        --   3->78|97, 6->33|218, 22->76|217, 26->244, 33->26|228, 37->6, 66->76|3, 72->103|98
        --   76->ret, 78->76|97, 97->143|212, 98->6|37, 102->224|22, 103->197, 120->163|140, 140->72|228
        --   143->76|217, 163->140, 197->98, 212->143|217, 217->120, 218->33, 224->76|22, 228->246|102
        --   244->66|228, 246->76|102
        -- loop back-edge(s): 244->66, 22->217; return state(s): 76
        while true do
            if state == 3 then
                if v793 > 0 then
                    state = 78
                else
                    state = 97
                end
            elseif state == 6 then
                if v792 then
                    state = 33
                else
                    state = 218
                end
            elseif state == 22 then
                if v793 ~= v793 then
                    state = 76
                else
                    state = 217
                end
            elseif state == 26 then
                v792 = u789[4][1]
                state = 244
                v797 = "Metamethod mismatch. [0x2]"
            elseif state == 33 then
                if v792 then
                    state = 26
                else
                    state = 228
                end
                v798 = 134
                v799 = 61
            elseif state == 37 then
                state = 6
                v792 = v791["hookfunction"]
            elseif state == 66 then
                v793 = 1
                v794 = 10
                if v794 ~= v794 then
                    state = 76
                else
                    state = 3
                end
                v795 = 1
            elseif state == 72 then
                v792 = u789[2][1]
                if v791 ~= v792 then
                    state = 103
                else
                    state = 98
                end
            elseif state == 76 then
                return
            elseif state == 78 then
                if v794 < v795 then
                    state = 76
                else
                    state = 97
                end
            elseif state == 97 then
                if v793 ~= v793 then
                    state = 143
                else
                    state = 212
                end
            elseif state == 98 then
                v792 = v791["getgenv"]
                if v792 then
                    state = 6
                else
                    state = 37
                end
            elseif state == 102 then
                if v793 <= 0 then
                    state = 224
                else
                    state = 22
                end
            elseif state == 103 then
                v792 = u789[4][1]
                state = 197
                v797 = "Metamethod mismatch. [0x1]"
            elseif state == 120 then
                v792, v791 = v796(v791, v792)
                if v792 then
                    state = 163
                else
                    state = 140
                end
                v796 = v792
            elseif state == 140 then
                if v792 then
                    state = 72
                else
                    state = 228
                end
            elseif state == 143 then
                if v795 < v794 then
                    state = 76
                else
                    state = 217
                end
            elseif state == 163 then
                state = 140
                v792 = v791
            elseif state == 197 then
                state = 98
                v792(v797)
            elseif state == 212 then
                if v793 <= 0 then
                    state = 143
                else
                    state = 217
                end
            elseif state == 217 then
                v791 = u789[3][1]
                v796 = u789[1][1]
                state = 120
                v792 = v795
            elseif state == 218 then
                state = 33
                v792 = v791["identifyexecutor"]
            elseif state == 224 then
                if v795 < v794 then
                    state = 76
                else
                    state = 22
                end
            elseif state == 228 then
                v795 = v795 + v793
                if v793 > 0 then
                    state = 246
                else
                    state = 102
                end
            elseif state == 244 then
                v792(v797)
                if v798 <= v799 then
                    state = 66
                else
                    state = 228
                end
            elseif state == 246 then
                if v794 < v795 then
                    state = 76
                else
                    state = 102
                end
            end
        end
    end
end
env.memo_mul_xorkey_gd = function(p800, p801, p802, p803)
    -- env.memo_mul_xorkey_gd  (original key: ld)
    -- kind: bitop
    -- Memoised mul(bxor(x,52631),y) over cache gd; MBA-obfuscated.
    p800.memo_cache_gd[p803] = -p800.bit_bxor(52631, p801) + (p800.bit_band(p800.bit_bnot(p802), p800.bit_bor(p800.bit_bxor(52631, p801), p802)) * p800.bit_band(p800.bit_bxor(52631, p801), p802) + (p800.bit_bor(p800.bit_bxor(52631, p801), p802) + (-p802 + p800.bit_band(p800.bit_bnot(p800.bit_bxor(52631, p801)), p802) * p800.bit_band(p800.bit_bnot(p802), p800.bit_bxor(52631, p801)) + p800.bit_band(p800.bit_bxor(52631, p801), p802) * p802 + 2 * p800.bit_band(p800.bit_band(p800.bit_bxor(52631, p801), p802), p802) + -(p800.bit_band(p800.bit_band(p800.bit_bnot(p800.bit_bxor(52631, p801)), p802), p800.bit_bnot(p800.bit_bxor(52631, p801))) * p800.bit_band(p800.bit_band(p800.bit_bnot(p802), p800.bit_bxor(52631, p801)), p800.bit_bnot(p802))) + -p800.bit_band(p800.bit_bxor(52631, p801), p802) + p800.bit_band(p800.bit_band(p800.bit_bnot(p800.bit_bxor(52631, p801)), p802), p800.bit_bnot(p800.bit_bxor(52631, p801))) * p800.bit_band(p800.bit_bnot(p802), p800.bit_bxor(52631, p801)))))
    return p800.memo_cache_gd[p803]
end
env.humanoid_rootpart_check = function(u804, u805)
    -- env.humanoid_rootpart_check  (original key: Na)
    -- kind: closure_builder
    -- Validates humanoid RootPart state.
    -- u805[3][1] ~ Roblox Player (used via Name)
    return function()
        local v807, v808, v809
        v809 = u805[1][1]
        v808 = u805[3][1]["Name"]
        v807 = v809[v808]
        if v807 then
            v808 = u805[1][1]
            v809 = v808[u805[3][1]["Name"]]
            v807 = v809["HumanoidRootPart"]
            if v807 then
                v808 = u805[1][1]
                v809 = v808[u805[3][1]["Name"]]
                v807 = v809["Humanoid"]
                if v807 then
                    if 0 < u805[1][1][u805[3][1]["Name"]]["Humanoid"]["Health"] then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                else
                    if v807 then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                end
            else
                if v807 then
                    if 0 < u805[1][1][u805[3][1]["Name"]]["Humanoid"]["Health"] then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                else
                    if v807 then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                end
            end
        else
            if v807 then
                v808 = u805[1][1]
                v809 = v808[u805[3][1]["Name"]]
                v807 = v809["Humanoid"]
                if v807 then
                    if 0 < u805[1][1][u805[3][1]["Name"]]["Humanoid"]["Health"] then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                else
                    if v807 then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                end
            else
                if v807 then
                    if 0 < u805[1][1][u805[3][1]["Name"]]["Humanoid"]["Health"] then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                else
                    if v807 then
                        u805[2][1]("DONT LIE TO ME.")
                        return
                    else
                        return
                    end
                end
            end
        end
    end
end
env.connect_bait_test = function(u810, u811)
    -- env.connect_bait_test  (original key: Ic)
    -- kind: closure_builder
    -- Tests signal Connect with a bait callback.
    return function()
        u811[1][1][u811[2][1]]["Connect"]("Test")
    end
end
env.memo_string_xor_kd = function(p816, p817, p818, p819)
    -- env.memo_string_xor_kd  (original key: Md)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Oc over cache Kd.
    p816.memo_cache_kd[p819] = p816.make_xor_decoder_alt(p817, p818)
    return p816.memo_cache_kd[p819]
end
env.teleport_tool_check_runner = function(u820, u821)
    -- env.teleport_tool_check_runner  (original key: A)
    -- kind: closure_builder
    -- Runs teleport-tool detection checks.
    -- u821[5][1] ~ table (used via insert)
    return function()
        local v823, v824, v825
        v823 = u821[5][1]["insert"]
        v825 = u821[2][1]
        v824 = u821[3][1]
        v825 = v825("Grandma cookies")
        v823(v824, v825)
        v824 = u820:teleport_tool_iy_detection({ u821[1], u821[7], u821[6], u821[8] })
        u821[4][1](v824)
        return
    end
end
env.wait_10_clear = function(u827, u828)
    -- env.wait_10_clear  (original key: B)
    -- kind: closure_builder
    -- Waits ~10s then clears a marker/state.
    -- u828[1][1] ~ task (used via wait)
    return function()
        u828[1][1]["wait"](10)
        u828[2][1] = nil
    end
end
env.fire_server_case_bait = function(u832, u833)
    -- env.fire_server_case_bait  (original key: Ja)
    -- kind: closure_builder
    -- FireServer bait with case-sensitive argument probe.
    return function()
        local v836 = u833[1][1]
        v836.FireSERVER(v836, nil)
    end
end
env.call_print = function(u838, u839)
    -- env.call_print  (original key: C)
    -- kind: wrapper
    -- Thin wrapper forwarding to the bundled print function.
    return function()
        local v841 = nil
        u839[1][1]()
    end
end
env.call_marker_method_5 = function(u842, u843)
    -- env.call_marker_method_5  (original key: Va)
    -- kind: closure_builder
    -- Invokes a marker method with a fixed argument count.
    return function()
        local v846 = u843[1][1]
        return v846._____(v846)
    end
end
env.store_varargs = function(p848, p849, ...)
    -- env.store_varargs  (original key: j)
    -- kind: utility
    -- Packs varargs into a holder/sequence table for later retrieval.
    local v850 = { ... }
    for i = 1, select("#", ...) do
        p848[p849 + i - 1] = v850[i]
    end
end
env.coroutine_create_resume = function(u851, u852)
    -- env.coroutine_create_resume  (original key: M)
    -- kind: closure_builder
    -- Creates and resumes a coroutine (bundle: coroutine library).
    -- u852[1][1] ~ coroutine (used via create, resume)
    return function(p853, ...)
        local v855, v856, v858
        v858 = u852[1][1]["create"]
        v855 = p853
        v856 = v858(v855)
        v855 = u852[1][1]["resume"]
        v858 = v856
        local v859, v860 = v855(v856, ...)
        return v859, v860
    end
end
env.random_formatted_string = function(u862, u863)
    -- env.random_formatted_string  (original key: H)
    -- kind: closure_builder
    -- Builds a random formatted string (bundle: math+string).
    -- u863[2][1] ~ string (used via byte, format)
    -- u863[1][1] ~ math (used via random)
    return function(p864)
        local v865 = 235
        local v866, v867, v868, v869, v870, v871, v872, v873, v874, v875, v876, v877, v878, v879, v880, v881, v882
        while true do
            local v883
            if v865 > 141 then
                if v865 < 220 then
                    if v865 >= 184 then
                        if v865 > 184 then
                            return v866
                        end
                        v883 = "%03d."
                        v869 = v867["format"]
                        v865 = 222 - v865
                        v870 = v868
                    else
                        v870 = v869(v867, v870)
                        v865 = v870 == nil and 355 - v865 or 394 - v865
                        v871 = v870
                        v883 = v867
                    end
                elseif v865 < 232 then
                    if v865 <= 220 then
                        v868 = v868(v869, v867)
                        v865 = 184
                        v883 = u863[2][1]
                    else
                        v865 = 24860 / v865
                        v877 = u863[2][1]["byte"]
                        v878 = v871
                        v883 = v867
                        v882 = 18
                    end
                elseif v865 <= 232 then
                    v872 = v872(v873, v874)
                    v880 = u863[1][1]
                    v873 = tostring
                    v865 = v875 < v876 and 118 or 235
                    v883 = v867
                else
                    v865 = 220
                    v868 = u863[1][1]["random"]
                    v879 = 78
                    v866 = ""
                    v883 = 35
                    v869 = 5
                    v875 = 183
                end
            elseif v865 < 118 then
                if v865 >= 110 then
                    if v865 > 110 then
                        local v884, v885, v886 = v869(v867, v870)
                        local v887
                        v869, v883, v887 = u862.generic_iterator(v884, v885, v886)
                        v870 = v869(v883, v887)
                        v865 = v870 == nil and 303 - v865 or 26216 / v865
                        v871 = v870
                    else
                        v877 = v877(v878)
                        v873 = 256
                        v872 = v877 + v868
                        v878 = v872 % v873
                        v865 = v873 < v879 and 118 or 141
                        v883 = v867
                    end
                elseif v865 > 38 then
                    v865 = v865 + 59
                    v874 = u862.box_values(v874(v880, v881))
                    v883 = v867
                else
                    local v888 = v869(v867, v870)
                    v883 = u863[2][1]
                    v866 = v866 .. v888
                    v869 = v883["gmatch"]
                    v865 = v879 < v875 and 177 - v865 or 7106 / v865
                end
            elseif v865 >= 139 then
                if v865 > 139 then
                    v865 = 373 - v865
                    v873 = "%03d."
                    v872 = u863[2][1]["format"]
                    v883 = v867
                    v874 = v878
                else
                    v865 = 116
                    v883 = p864
                    v879 = 208
                    v876 = 214
                    v875 = 74
                    v870 = "."
                end
            elseif v865 <= 118 then
                v865 = v865 + -53
                v874 = v880["random"]
                v883 = v867
                v880 = 10
                v881 = 99
            else
                v873 = v873(u862.unbox_values(v874))
                v874 = v872 .. v873
                v866 = v866 .. v874
                v865 = v882 < v881 and 168 or 235
                v883 = v867
            end
            v867 = v883
        end
    end
end
env.numeric_loop_probe = function(u890, u891)
    -- env.numeric_loop_probe  (original key: Lb)
    -- kind: closure_builder
    -- Numeric loop used as a timing/consistency probe.
    return function(p892, p893)
        local v895, v896, v899, v900, v901, v902, v903
        for v899 = 1, 8, 1 do
            v903 = u891[1][1]
            v900 = u891[3][1]
            v901 = v899
            v903, v900 = v903(v900, v901)
            v901 = v903
            if v903 then
                v895 = u891[2][1]
                v896 = v900
                v895 = v895(v896)
                v896 = "table"
                v901 = v895 == v896
            end
            if v901 then
                v902 = "hookfunction"
                v895 = rawget
                v896 = v900
                v895 = v895(v896, v902)
                v896 = nil
                v901 = v895 ~= v896
            end
            if v901 then
                v901 = true
                u891[4][1] = v901
                break
            end
        end
        v899 = rawget
        return v899(p892, p893)
    end
end
env.saveinstance_detection_2 = function(u905, u906)
    -- env.saveinstance_detection_2  (original key: s)
    -- kind: closure_builder
    -- Detects SaveInstance-style exploitation (variant 2).
    -- u906[9][1] ~ task (used via wait)
    return function()
        local function detect_saveinstance_loop(p25)
            local v27, v28, v29, v30, v31
            while true do
                if p25["ClassName"] == "UGCValidationService" then
                    v30 = 252
                    v31 = 182
                    u906[12][1]("Detected - Saveinstance [0x1].")
                    while true do
                        Instance["new"]("Part", workspace)
                        if v30 <= v31 then
                            break
                        end
                    end
                else
                    return
                end
            end
        end
        local function detect_saveinstance_callback(p1607)
            local v1609, v1610, v1611
            if p1607["ClassName"] == "UGCValidationService" then
                u906[12][1]("Detected - Saveinstance [0x1].")
                while true do
                    Instance["new"]("Part", workspace)
                end
            end
            return
        end
        local state = 60
        local v908, v909, v910, v911, v912, v913, v914, v915, v916, v917
        -- de-flattened dispatcher: 30 states (7, 12, 18, 30, 41, 42, 58, 60, 63, 64, 71, 81, 105, 125, 128, 130, 131, 139, 156, 159, 167, 178, 192, 201, 221, 222, 227, 242, 251, 253)
        -- genuine detection loop (not a linear chain); entry state 60
        -- firing order (state -> successor; | = runtime branch):
        --   7->58, 12->18, 18->7, 30->42|227, 41->81|222, 42->251, 58->63, 60->253
        --   63->192|64, 64->ret, 71->130, 81->156, 105->227|178, 125->41|7, 128->178|131, 130->71
        --   131->139, 139->178|7, 156->131|222, 159->242, 167->125, 178->12|167, 192->105, 201->41|64
        --   221->128, 222->159, 227->201, 242->30, 251->130, 253->221
        -- loop back-edge(s): 139->178, 139->7, 71->130, 30->227, 105->178; return state(s): 64
        while true do
            if state == 7 then
                state = 58
                v912 = 172
                v913 = 125
            elseif state == 12 then
                state = 18
                v915 = u906[12][1]
                v916 = v914
            elseif state == 18 then
                state = 7
                v915(v916)
            elseif state == 30 then
                v910 = v910(v911, v908)
                if v910 then
                    state = 42
                else
                    state = 227
                end
            elseif state == 41 then
                if v917 then
                    state = 81
                else
                    state = 222
                end
                v912 = 189
                v913 = 14
            elseif state == 42 then
                state = 251
                v910 = u906[12][1]
                v911 = "Detected - Saveinstance [0x2]."
            elseif state == 58 then
                state = 63
                v908 = u906[6][1]
                v911 = v908.IsStudio
            elseif state == 60 then
                state = 253
                v910 = table["insert"]
                v909 = "IsraelTheme"
                v908 = u906[2][1]
                v911 = u906[3][1]
                v917 = nil
                v912 = 255
                v913 = 142
            elseif state == 63 then
                v911 = v911(v908)
                v910 = not v911
                if v910 then
                    state = 192
                else
                    state = 64
                end
            elseif state == 64 then
                return
            elseif state == 71 then
                state = 130
                v910(v911, v908)
            elseif state == 81 then
                state = 156
                v910 = v917.Disconnect
                v911 = v917
            elseif state == 105 then
                v917 = v910(v911, v908)
                if v913 <= v912 then
                    state = 227
                else
                    state = 178
                end
                v910 = v917
            elseif state == 125 then
                v915(v916)
                if v912 <= v913 then
                    state = 41
                else
                    state = 7
                end
            elseif state == 128 then
                v910(v911, v908)
                v908 = "RBXScriptSignal"
                v910 = { [3] = 1, [1] = u906[4][1] }
                v910[2] = v910
                v911 = { [3] = 1, [1] = "ServiceAdded" }
                v911[2] = v911
                if v912 < v913 then
                    state = 178
                else
                    state = 131
                end
            elseif state == 130 then
                state = 71
                v911 = "Part"
                v910 = Instance["new"]
                v908 = workspace
            elseif state == 131 then
                v908 = { [3] = 1, [1] = v908 }
                state = 139
                v908[2] = v908
                v914 = u905:signal_connect_wrapper({ u906[10], v910, u906[12], v911, u906[8], u906[11], v908, u906[7], u906[1] })
                v909 = u906[1][1]
            elseif state == 139 then
                v909, v914 = v909(v914)
                v915 = not v909
                if v915 then
                    state = 178
                else
                    state = 7
                end
            elseif state == 156 then
                v910(v911)
                if v912 < v913 then
                    state = 131
                else
                    state = 222
                end
            elseif state == 159 then
                state = 242
                v917 = v910(v911, v908)
                v910 = v917
            elseif state == 167 then
                state = 125
                v916 = "Unknown."
                v915 = u906[12][1]
            elseif state == 178 then
                if v914 then
                    state = 12
                else
                    state = 167
                end
                v912 = 128
                v913 = 96
            elseif state == 192 then
                state = 105
                v908 = detect_saveinstance_callback
                v911 = u906[4][1]["ServiceAdded"]
                v910 = v911.Connect
            elseif state == 201 then
                v910 = v910(v911)
                if v910 then
                    state = 41
                else
                    state = 64
                end
            elseif state == 221 then
                state = 128
            elseif state == 222 then
                v908 = detect_saveinstance_loop
                v911 = u906[4][1]["ServiceAdded"]
                state = 159
                v910 = v911.Connect
                v917 = nil
            elseif state == 227 then
                state = 201
                v910 = u906[9][1]["wait"]
                v911 = 5
            elseif state == 242 then
                v908 = "UGCValidationService"
                state = 30
                v911 = u906[4][1]
                v910 = v911.FindService
            elseif state == 251 then
                state = 130
                v910(v911)
            elseif state == 253 then
                state = 221
                v908 = v908(v909)
            end
        end
    end
end
env.memo_store_sd = function(p924, p925, p926)
    -- env.memo_store_sd  (original key: td)
    -- kind: wrapper
    -- Stores a computed value into cache sd under an id key (memo write helper).
    p924.memo_cache_sd[p926] = p925
    return p924.memo_cache_sd[p926]
end
env.gui_element_check = function(u927, u928)
    -- env.gui_element_check  (original key: lc)
    -- kind: closure_builder
    -- Validates presence/state of a GUI element.
    return function(p929, p930, p931)
        local v933, v934, v937, v938, v939, v940, v941
        v933 = u928[1][1]["new"]
        v934 = "TextButton"
        v933 = v933(v934)
        local v943 = "Name"
        v933[v943] = p929
        v933["Position"] = p930
        v933["Size"] = p931
        while true do
            local v944 = "BackgroundTransparency"
            v933[v944] = 0.99
            v933["BorderSizePixel"] = 0
            v933["Text"] = ""
            v940 = 173
            v941 = 58
            v934 = false
            v933["AutoButtonColor"] = v934
            local v942 = true
            v933["Visible"] = v942
            v933["Active"] = v942
            v933["Selectable"] = false
            v934 = u928[2][1]
            if 156 < 39 then

            else
                break
            end
        end
        while true do
            v933["Parent"] = v934
            v934 = { [3] = 1, [1] = false }
            v934[2] = v934
            v938 = v933["MouseButton1Down"]
            v939 = u927:set_flag_true_sc({ v934 })
            v938.Connect(v938, v939)
            if v940 <= v941 then

            else
                return v933, u927:consume_flag({ v934 })
            end
        end
    end
end
env.kick_call_normal = function(u945, u946)
    -- env.kick_call_normal  (original key: dc)
    -- kind: closure_builder
    -- Builder that issues a player kick with a normal-case message.
    -- u946[1][1] ~ Roblox Player (used via Kick)
    return function()
        local v948 = nil
        v948 = u946[1][1]["Kick"]
        return v948() == nil
    end
end
env.anticheat_main_loop = function(u950)
    -- env.anticheat_main_loop  (original key: k)
    -- kind: closure_builder
    -- Top-level anticheat orchestration loop driving the checks.
    return function(...)
        local state = 15
        local v952 = nil
        local function read_mainloop_sentinel()
            return v952[1]["____"]
        end
        local function call_mainloop_sentinel()
            local v1481 = v952[1]
            v1481.____(v1481)
        end
        local function clear_mainloop_sentinel()
            v952[1]["____"] = nil
        end
        local v953 = nil
        local function probe_players_service_call()
            local v841 = nil
            v953[1]()
        end
        local v954, v955, v956, v957, v958, v959, v960, v961
        local function check_assert_hooks()
            local state = 93
            local v1491, v1492, v1493, v1494
            v1492 = v961[1]
            v1493 = u950.trip_assert_true
            v1492, v1493 = v1492(v1493)
            v1494 = u950.trip_assert_false
            v1491 = v961[1]
            v1491, v1494 = v1491(v1494)
            if not v1492 then

            else
                if v1491 then

                else

                end
            end
            if state < 224 then
                return true
            end
            if state > 224 then
                return false
            end
            return false
        end
        local v962, v963
        local function report_larp_1()
            v963[1]("larp #1")
        end
        local v964 = nil
        local function build_asset_blacklist()
            local v1243, v1244, v1245, v1246, v1247, v1248, v1249
            v1247 = v956[1]["insert"]
            v1244 = v964[1]
            v1248 = "SlopGamingChair"
            v1243 = v957[1]
            v1245 = 97
            v1246 = 130
            v1244 = v1244(v1248)
            v1247(v1243, v1244)
            v1243 = {}
            v1244 = true
            v1243["rbxassetid://5034718129"] = v1244
            v1243["rbxassetid://5642310344"] = v1244
            v1243["rbxassetid://5642383285"] = v1244
            v1243["rbxassetid://5034718180"] = v1244
            local v1256 = "rbxassetid://5054663650"
            v1243[v1256] = v1244
            v1243["rbxassetid://5034768003"] = v1244
            v1243["rbxassetid://1427967925"] = v1244
            v1243["rbxassetid://5060023708"] = v1244
            v1243["rbxassetid://5448127505"] = v1244
            local v1261 = "rbxassetid://6234266378"
            v1243[v1261] = v1244
            v1243["rbxassetid://6401617475"] = v1244
            v1243["rbxassetid://6425281788"] = v1244
            v1243["rbxassetid://1281023007"] = v1244
            v1243["rbxassetid://1072518406"] = v1244
            v1243["rbxassetid://1072518502"] = v1244
            v1243["rbxassetid://2764171053"] = v1244
            v1243["rbxassetid://6578871732"] = v1244
            v1243["rbxassetid://6578933307"] = v1244
            v1243["rbxassetid://6579106223"] = v1244
            if v1245 <= v1246 then
                local v1260 = "rbxassetid://1204397029"
                v1243[v1260] = v1244
                v1243["rbxassetid://4702850565"] = v1244
                v1243["rbxassetid://5587865193"] = v1244
                v1243["rbxassetid://11702779517"] = v1244
                v1243["rbxassetid://13363121645"] = v1244
                v1243["rbxassetid://137842439297855"] = v1244
                v1243["rbxassetid://1352543873"] = v1244
                v1245 = 240
                v1246 = 213
                v1243["rbxassetid://6065821596"] = v1244
                v1243["rbxassetid://6065775281"] = v1244
                v1247 = { [3] = 1, [1] = v1243 }
                v1247[2] = v1247
                v1248 = "avatar"
                v1249 = "configs"
                v1244 = {}
                if v1245 < v1246 then
                    local v1258 = { [3] = 1, [1] = v1244 }
                    local function is_unlisted_rbxasset(p1375)
                        local v1377, v1378, v1379, v1380, v1381
                        v1378 = p1375.match
                        v1379 = "^rbxasset://([^/]+)"
                        v1377 = p1375
                        v1377 = v1378(v1377, v1379)
                        if v1377 then
                            v1378 = v1377
                            v1380 = v1258[1]
                            v1379 = v956[1]["find"]
                            v1381 = v1378
                            v1379 = v1379(v1380, v1381)
                            if not v1379 then
                                return true
                            else
                                return false
                            end
                        else
                            v1378 = v1377
                            if v1377 then
                                return true
                            else
                                return false
                            end
                        end
                    end
                    v1258[2] = v1258
                    return
                else
                    v1244[5] = "sky"
                    v1244[3] = "fonts"
                    v1244[8] = "LuaPackages"
                    v1244[1] = v1248
                    v1244[2] = v1249
                    v1244[6] = "sounds"
                    v1244[4] = "models"
                    v1244[7] = "textures"
                    local v1258 = { [3] = 1, [1] = v1244 }
                    local function is_unlisted_rbxasset(p1375)
                        local v1377, v1378, v1379, v1380, v1381
                        v1378 = p1375.match
                        v1379 = "^rbxasset://([^/]+)"
                        v1377 = p1375
                        v1377 = v1378(v1377, v1379)
                        if v1377 then
                            v1378 = v1377
                            v1380 = v1258[1]
                            v1379 = v956[1]["find"]
                            v1381 = v1378
                            v1379 = v1379(v1380, v1381)
                            if not v1379 then
                                return true
                            else
                                return false
                            end
                        else
                            v1378 = v1377
                            if v1377 then
                                return true
                            else
                                return false
                            end
                        end
                    end
                    v1258[2] = v1258
                    return
                end
            else
                v1244[5] = "sky"
                v1244[3] = "fonts"
                v1244[8] = "LuaPackages"
                v1244[1] = v1248
                v1244[2] = v1249
                v1244[6] = "sounds"
                v1244[4] = "models"
                v1244[7] = "textures"
                local v1258 = { [3] = 1, [1] = v1244 }
                local function is_unlisted_rbxasset(p1375)
                    local v1377, v1378, v1379, v1380, v1381
                    v1378 = p1375.match
                    v1379 = "^rbxasset://([^/]+)"
                    v1377 = p1375
                    v1377 = v1378(v1377, v1379)
                    if v1377 then
                        v1378 = v1377
                        v1380 = v1258[1]
                        v1379 = v956[1]["find"]
                        v1381 = v1378
                        v1379 = v1379(v1380, v1381)
                        if not v1379 then
                            return true
                        else
                            return false
                        end
                    else
                        v1378 = v1377
                        if v1377 then
                            return true
                        else
                            return false
                        end
                    end
                end
                v1258[2] = v1258
                return
            end
        end
        local v965, v966
        local function wait_then_clear_list()
            v966[1]["wait"](10)
            v957[1] = nil
        end
        local function wait_three_seconds()
            v966[1]["wait"](3)
        end
        local function spawn_infinite_yield_check()
            local function detect_infinite_yield_tool()
                local v298, v299, v300, v301, v302, v303, v304, v305, v306, v307
                while true do
                    v303 = v966[1]["wait"]
                    v304 = 1
                    v303 = v303(v304)
                    if v303 then
                        while true do
                            v304 = v952[1]
                            v298 = "Teleport Tool"
                            v303 = v304.FindFirstChild
                            v305 = 45
                            v306 = 16
                            v299 = true
                            v303 = v303(v304, v298, v299)
                            v299 = v960[1]
                            v304 = nil
                            v298 = v299["Character"]
                            if v298 then

                            else
                                v299 = v960[1]["CharacterAdded"]
                                v298 = v299.Wait
                                v298 = v298(v299)
                            end
                            v300 = v960[1]["Backpack"]
                            v301 = "Teleport Tool"
                            v299 = v300.FindFirstChild
                            v302 = true
                            v299 = v299(v300, v301, v302)
                            v302 = "Teleport Tool"
                            v300 = v298.FindFirstChild
                            v301 = v298
                            v307 = true
                            v304 = v300(v301, v302, v307)
                            v301 = nil
                            v300 = v303 ~= v301
                            if v300 then

                            else
                                v301 = nil
                                v300 = v304 ~= v301
                            end
                            if v300 then

                            else
                                v301 = nil
                                v300 = v299 ~= v301
                            end
                            if v300 then
                                v963[1]("Skill issue. You are using IY")
                                if v305 < v306 then

                                else
                                    break
                                end
                            else
                                break
                            end
                        end
                    else
                        return
                    end
                end
            end
            local v823, v824, v825
            v823 = v956[1]["insert"]
            v825 = v964[1]
            v824 = v957[1]
            v825 = v825("Grandma cookies")
            v823(v824, v825)
            v961[1](detect_infinite_yield_tool)
            return
        end
        local v967 = nil
        local function setup_walkspeed_monitor()
            local v546, v547, v548, v549
            local function on_character_added_monitor(p1543)
                v549[1](p1543)
            end
            v549 = v956[1]["insert"]
            v548 = "WalkSpeedChange"
            v547 = v964[1]
            v546 = v957[1]
            v547 = v547(v548)
            v549(v546, v547)
            v549 = { [3] = 1, [1] = u950:humanoid_property_monitor({ v958, v963, v955, v962, v961, v967 }) }
            v549[2] = v549
            v960[1]["CharacterAdded"].Connect(v960[1]["CharacterAdded"], on_character_added_monitor)
            return
        end
        local v968, v969, v970, v971, v972, v973, v974, v975, v976, v977, v978, v979, v980, v981, v982, v983, v984, v985
        local function setup_terrain_xray_monitor()
            local function detect_xray_transparency(p587)
                local v589, v590
                v589 = p587.find
                v590 = p587
                v589 = v589(v590, "LocalTransparencyModifier")
                if v589 then
                    v963[1]("Nice xray.")
                    return
                else
                    return
                end
            end
            local v1145, v1146, v1147, v1150, v1151, v1152, v1153
            v1152 = { [3] = 1, [1] = v985[1] }
            v1152[2] = v1152
            v1145 = { [3] = 1, [1] = "Changed" }
            v1145[2] = v1145
            v1146 = { [3] = 1, [1] = "RBXScriptSignal" }
            v1146[2] = v1146
            while true do
                v1147 = v961[1]
                v1153 = u950:signal_connect_wrapper({ v955, v1152, v963, v1145, v962, v958, v1146, v967, v961 })
                v1147, v1153 = v1147(v1153)
                if not v1147 then
                    if v1153 then
                        v963[1](v1153)
                    else
                        v963[1]("Unknown.")
                    end
                end
                v1146 = v985[1]
                v1147 = "Terrain"
                v1145 = v1146.WaitForChild
                v1145 = v1145(v1146, v1147)
                v1152 = v1145["Changed"]
                v1146 = detect_xray_transparency
                if 95 <= 237 then
                    break
                end
            end
            v1145 = v1152
            v1152 = v1152.Connect
            v1152(v1145, v1146)
            return
        end
        local function check_gravity_tamper()
            local state = 92
            local v494, v495, v496, v497, v498, v499, v500, v501, v502
            -- de-flattened dispatcher: 30 states (5, 12, 28, 46, 61, 67, 75, 78, 89, 92, 95, 108, 112, 117, 127, 137, 164, 175, 180, 194, 200, 201, 212, 213, 224, 230, 240, 243, 246, 250)
            -- genuine detection loop (not a linear chain); entry state 92
            -- firing order (state -> successor; | = runtime branch):
            --   5->224|89, 12->213, 28->117|175, 46->137, 61->240, 67->46, 75->200|12, 78->230|67
            --   89->224, 92->194, 95->127, 108->ret, 112->5|108, 117->246, 127->212, 137->28|78
            --   164->180, 175->250, 180->67, 194->201, 200->164, 201->75|180, 212->112, 213->180
            --   224->61|212, 230->243, 240->212|175, 243->95, 246->78, 250->78
            -- loop back-edge(s): 240->212, 250->78, 224->212, 78->67; return state(s): 108
            while true do
                if state == 5 then
                    v500 = 200
                    v497 = v985[1]["gravity"]
                    v496 = v500 < v497
                    if v496 then
                        state = 224
                    else
                        state = 89
                    end
                elseif state == 12 then
                    v495 = "Unknown."
                    state = 213
                    v494 = v963[1]
                elseif state == 28 then
                    if v502 then
                        state = 117
                    else
                        state = 175
                    end
                elseif state == 46 then
                    state = 137
                    v500 = { [3] = 1, [1] = v500 }
                    v500[2] = v500
                    v501 = v961[1]
                    v502 = u950:signal_connect_wrapper({ v955, v496, v963, v497, v962, v958, v500, v967, v961 })
                elseif state == 61 then
                    v497 = "Unauthorized action. [0x8]"
                    state = 240
                    v496 = v963[1]
                elseif state == 67 then
                    v500 = "RBXScriptSignal"
                    v496 = { [3] = 1, [1] = v985[1] }
                    v496[2] = v496
                    state = 46
                    v497 = { [3] = 1, [1] = "Changed" }
                    v497[2] = v497
                elseif state == 75 then
                    if v502 then
                        state = 200
                    else
                        state = 12
                    end
                elseif state == 78 then
                    if v498 <= v499 then
                        state = 230
                    else
                        state = 67
                    end
                elseif state == 89 then
                    v500 = 190
                    state = 224
                    v497 = v985[1]["gravity"]
                    v496 = v497 < v500
                elseif state == 92 then
                    v496 = { [3] = 1, [1] = v985[1] }
                    v496[2] = v496
                    v497 = { [3] = 1, [1] = "Gravity" }
                    state = 194
                    v497[2] = v497
                    v500 = { [3] = 1, [1] = "number" }
                    v500[2] = v500
                elseif state == 95 then
                    state = 127
                elseif state == 108 then
                    return
                elseif state == 112 then
                    v496 = v496()
                    if v496 then
                        state = 5
                    else
                        state = 108
                    end
                elseif state == 117 then
                    state = 246
                    v494 = v963[1]
                    v495 = v502
                elseif state == 127 then
                    state = 212
                    v496(v497, v500)
                elseif state == 137 then
                    v501, v502 = v501(v502)
                    v494 = not v501
                    if v494 then
                        state = 28
                    else
                        state = 78
                    end
                elseif state == 164 then
                    state = 180
                    v494(v495)
                elseif state == 175 then
                    state = 250
                    v495 = "Unknown."
                    v494 = v963[1]
                elseif state == 180 then
                    state = 67
                elseif state == 194 then
                    state = 201
                    v502 = u950:signal_connect_wrapper({ v955, v496, v963, v497, v962, v958, v500, v967, v961 })
                    v501 = v961[1]
                    v498 = 0
                    v499 = 40
                elseif state == 200 then
                    state = 164
                    v494 = v963[1]
                    v495 = v502
                elseif state == 201 then
                    v501, v502 = v501(v502)
                    v494 = not v501
                    if v494 then
                        state = 75
                    else
                        state = 180
                    end
                elseif state == 212 then
                    v497 = v966[1]
                    state = 112
                    v496 = v497["wait"]
                    v498 = 115
                    v499 = 179
                elseif state == 213 then
                    state = 180
                    v494(v495)
                elseif state == 224 then
                    if v496 then
                        state = 61
                    else
                        state = 212
                    end
                elseif state == 230 then
                    state = 243
                    v496 = v956[1]["insert"]
                    v500 = v964[1]
                    v497 = v957[1]
                    v501 = "SkibidiTamper"
                elseif state == 240 then
                    v496(v497)
                    if v498 <= v499 then
                        state = 212
                    else
                        state = 175
                    end
                elseif state == 243 then
                    state = 95
                    v500 = v500(v501)
                elseif state == 246 then
                    state = 78
                    v494(v495)
                elseif state == 250 then
                    state = 78
                    v494(v495)
                end
            end
        end
        local v986, v987, v988, v989
        local function wrap_coroutine_resume(p853, ...)
            local v855, v856, v858
            v858 = v989[1]["create"]
            v855 = p853
            v856 = v858(v855)
            v855 = v989[1]["resume"]
            v858 = v856
            local v859, v860 = v855(v856, ...)
            return v859, v860
        end
        local v990, v991, v992
        local function is_c_function_source(p720)
            local v722, v723, v724, v725
            v723 = v992[1]["info"]
            v724 = p720
            v725 = "s"
            v723 = v723(v724, v725)
            v724 = "[C]"
            v722 = v723 == v724
            if v722 then
                return v722
            else
                v723 = v992[1]["info"]
                v724 = p720
                v725 = "s"
                v723 = v723(v724, v725)
                v724 = "=[C]"
                v722 = v723 == v724
                return v722
            end
        end
        local function check_function_environment(p138)
            local function set_empty_environment()
                local v169 = {}
                setfenv(p138[1], v169)
            end
            local v140, v141, v142, v143, v144, v145, v146
            p138 = { [3] = 1, [1] = p138 }
            p138[2] = p138
            v142 = p138[1]
            v141 = v967[1]
            v141 = v141(v142)
            if not v141 then
                v963[1]("Wrong, next. [0x30]")
                v141 = p138[1]
                v140 = v992[1]["info"]
                v142 = "l"
                v140 = v140(v141, v142)
                if v140 ~= -1 then
                    v963[1]("Number. no [0x12F]")
                    v141 = v961[1]
                    v142 = set_empty_environment
                    v141, v142 = v141(v142)
                    if v141 then
                        v963[1]("Fail. [0x99A]")
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    else
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    end
                else
                    v141 = v961[1]
                    v142 = set_empty_environment
                    v141, v142 = v141(v142)
                    if v141 then
                        v963[1]("Fail. [0x99A]")
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    else
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    end
                end
            else
                v141 = p138[1]
                v140 = v992[1]["info"]
                v142 = "l"
                v140 = v140(v141, v142)
                if v140 ~= -1 then
                    v963[1]("Number. no [0x12F]")
                    v141 = v961[1]
                    v142 = set_empty_environment
                    v141, v142 = v141(v142)
                    if v141 then
                        v963[1]("Fail. [0x99A]")
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    else
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    end
                else
                    v141 = v961[1]
                    v142 = set_empty_environment
                    v141, v142 = v141(v142)
                    if v141 then
                        v963[1]("Fail. [0x99A]")
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    else
                        v144 = tostring
                        v145 = v142
                        v145 = v144(v145)
                        v146 = "cannot change environment"
                        v144 = v145.find
                        v144 = v144(v145, v146)
                        if not v144 then
                            v963[1]("Fail. [0x33F]")
                            return true
                        else
                            return true
                        end
                    end
                end
            end
        end
        local function probe_caller_info_mainloop()
            return v992[1]["info"](2, "f\0")
        end
        local v993, v994, v995
        local function shift_string_bytes(p669)
            local v671, v672, v673, v674, v675, v676, v677, v678, v679
            v672 = v995[1]["gmatch"]
            v673 = p669
            v674 = "."
            v675 = ""
            local v680, v681, v682 = v672(v673, v674)
            local v683
            v672, v673, v683 = u950.generic_iterator(v680, v681, v682)
            v678 = v672(v673, v683)
            v674 = v678
            if v678 == nil then

            else
                while true do
                    v676 = v995[1]["byte"]
                    v671 = v678
                    v677 = 1
                    v676 = v676(v671, v677)
                    v677 = 100
                    v671 = v676 + v677
                    v677 = v995[1]["char"]
                    v679 = v671
                    v677 = v677(v679)
                    v675 = v675 .. v677
                    v678 = v672(v673, v674)
                    v674 = v678
                    if v678 == nil then
                        return v675
                    end
                end
            end
            return v675
        end
        local v996 = nil
        local function setup_script_environment()
            local v1451 = nil
            local function script_index_metamethod(p1549, p1550)
                local v1552, v1553
                v1552 = tostring
                v1553 = p1550
                v1553 = v1552(v1553)
                v1552 = v1553.lower
                v1552 = v1552(v1553)
                if v1552 == "script" then
                    v963[1](".")
                    v1552 = v977[1]["new"]
                    v1553 = "ModuleScript"
                    return v1552(v1553)
                else
                    return v1451[1][p1550]
                end
            end
            local v1452, v1453, v1454, v1455
            v1451 = v993[1]
            v1451 = { [3] = 1, [1] = v1451() }
            v1451[2] = v1451
            v1453 = {}
            v1452 = v996[1]
            v1455 = v1453
            v1454 = {}
            v1454["__index"] = script_index_metamethod
            v1452(v1453, v1454)
            setfenv(1, v1455)
            return
        end
        local v997, v998
        local function run_metamethod_mismatch_check()
            local function call_mainloop_sentinel_5()
                local v846 = v952[1]
                return v846._____(v846)
            end
            local state = 201
            local v173, v174, v175, v176
            local function check_metamethod_mismatch()
                local state = 66
                local v791, v792, v793, v794, v795, v796, v797, v798, v799
                -- de-flattened dispatcher: 26 states (3, 6, 22, 26, 33, 37, 66, 72, 76, 78, 97, 98, 102, 103, 120, 140, 143, 163, 197, 212, 217, 218, 224, 228, 244, 246)
                -- genuine detection loop (not a linear chain); entry state 66
                -- firing order (state -> successor; | = runtime branch):
                --   3->78|97, 6->33|218, 22->76|217, 26->244, 33->26|228, 37->6, 66->76|3, 72->103|98
                --   76->ret, 78->76|97, 97->143|212, 98->6|37, 102->224|22, 103->197, 120->163|140, 140->72|228
                --   143->76|217, 163->140, 197->98, 212->143|217, 217->120, 218->33, 224->76|22, 228->246|102
                --   244->66|228, 246->76|102
                -- loop back-edge(s): 244->66, 22->217; return state(s): 76
                while true do
                    if state == 3 then
                        if v793 > 0 then
                            state = 78
                        else
                            state = 97
                        end
                    elseif state == 6 then
                        if v792 then
                            state = 33
                        else
                            state = 218
                        end
                    elseif state == 22 then
                        if v793 ~= v793 then
                            state = 76
                        else
                            state = 217
                        end
                    elseif state == 26 then
                        v792 = v963[1]
                        state = 244
                        v797 = "Metamethod mismatch. [0x2]"
                    elseif state == 33 then
                        if v792 then
                            state = 26
                        else
                            state = 228
                        end
                        v798 = 134
                        v799 = 61
                    elseif state == 37 then
                        state = 6
                        v792 = v791["hookfunction"]
                    elseif state == 66 then
                        v793 = 1
                        v794 = 10
                        if v794 ~= v794 then
                            state = 76
                        else
                            state = 3
                        end
                        v795 = 1
                    elseif state == 72 then
                        v792 = v176[1]
                        if v791 ~= v792 then
                            state = 103
                        else
                            state = 98
                        end
                    elseif state == 76 then
                        return
                    elseif state == 78 then
                        if v794 < v795 then
                            state = 76
                        else
                            state = 97
                        end
                    elseif state == 97 then
                        if v793 ~= v793 then
                            state = 143
                        else
                            state = 212
                        end
                    elseif state == 98 then
                        v792 = v791["getgenv"]
                        if v792 then
                            state = 6
                        else
                            state = 37
                        end
                    elseif state == 102 then
                        if v793 <= 0 then
                            state = 224
                        else
                            state = 22
                        end
                    elseif state == 103 then
                        v792 = v963[1]
                        state = 197
                        v797 = "Metamethod mismatch. [0x1]"
                    elseif state == 120 then
                        v792, v791 = v796(v791, v792)
                        if v792 then
                            state = 163
                        else
                            state = 140
                        end
                        v796 = v792
                    elseif state == 140 then
                        if v792 then
                            state = 72
                        else
                            state = 228
                        end
                    elseif state == 143 then
                        if v795 < v794 then
                            state = 76
                        else
                            state = 217
                        end
                    elseif state == 163 then
                        state = 140
                        v792 = v791
                    elseif state == 197 then
                        state = 98
                        v792(v797)
                    elseif state == 212 then
                        if v793 <= 0 then
                            state = 143
                        else
                            state = 217
                        end
                    elseif state == 217 then
                        v791 = v997[1]
                        v796 = v961[1]
                        state = 120
                        v792 = v795
                    elseif state == 218 then
                        state = 33
                        v792 = v791["identifyexecutor"]
                    elseif state == 224 then
                        if v795 < v794 then
                            state = 76
                        else
                            state = 22
                        end
                    elseif state == 228 then
                        v795 = v795 + v793
                        if v793 > 0 then
                            state = 246
                        else
                            state = 102
                        end
                    elseif state == 244 then
                        v792(v797)
                        if v798 <= v799 then
                            state = 66
                        else
                            state = 228
                        end
                    elseif state == 246 then
                        if v794 < v795 then
                            state = 76
                        else
                            state = 102
                        end
                    end
                end
            end
            v173 = v957[1]
            v176 = v956[1]["insert"]
            v174 = v964[1]
            v175 = "AntiPookie"
            v174 = v174(v175)
            v176(v173, v174)
            while true do
                v176 = v997[1]
                v176 = { [3] = 1, [1] = v176() }
                v176[2] = v176
                v173 = v990[1]
                v174 = call_mainloop_sentinel_5
                v175 = check_metamethod_mismatch
                if 80 < 104 then
                    break
                end
            end
            v173(v174, v175)
            local v179 = v966[1]
            v174 = u950:metamethod_hook_detection({
                v994,
                v977,
                v987,
                v963,
                v955,
                v973,
                v998,
                v997,
                v989,
                v993,
                v996,
                v992,
                v988,
                v952,
                v995,
                v990,
                v961,
                v985,
                v972,
                v966,
                v991,
            })
            v179["spawn"](v174)
            return
        end
        local v999, v1000, v1001, v1002
        local function is_vehicle_descendant(p1316)
            local v1318, v1319, v1320, v1321, v1322
            v1321 = v1002[1]
            v1320 = v1321[p1316]
            if v1320 then
                v1318 = 165
                v1319 = 4
                if v1320 then
                    return true
                else
                    v1322 = "Jeep"
                    v1320 = p1316.FindFirstAncestor
                    v1321 = p1316
                    v1320 = v1320(v1321, v1322)
                    if v1320 then
                        if v1320 then
                            return true
                        else
                            return false
                        end
                    else
                        v1320 = p1316["Parent"]
                        if v1320 then
                            if p1316["Parent"]["Name"] == "Chassis" then
                                return true
                            else
                                return false
                            end
                        else
                            if v1320 then
                                return true
                            else
                                return false
                            end
                        end
                    end
                end
            else
                v1322 = p1316["Parent"]
                v1321 = v1002[1]
                v1320 = v1321[v1322]
                if 165 <= 4 then
                    v1320 = p1316["Parent"]
                    if v1320 then
                        if p1316["Parent"]["Name"] == "Chassis" then
                            return true
                        else
                            return false
                        end
                    else
                        if v1320 then
                            return true
                        else
                            return false
                        end
                    end
                else
                    if v1320 then
                        return true
                    else
                        v1322 = "Jeep"
                        v1320 = p1316.FindFirstAncestor
                        v1321 = p1316
                        v1320 = v1320(v1321, v1322)
                        if v1320 then
                            if v1320 then
                                return true
                            else
                                return false
                            end
                        else
                            v1320 = p1316["Parent"]
                            if v1320 then
                                if p1316["Parent"]["Name"] == "Chassis" then
                                    return true
                                else
                                    return false
                                end
                            else
                                if v1320 then
                                    return true
                                else
                                    return false
                                end
                            end
                        end
                    end
                end
            end
        end
        local function mark_vehicle_flag(p525)
            if p525 then
                v1002[1][p525] = true
                return
            else
                return
            end
        end
        local v1003 = nil
        local function check_rbxscriptsignal_hook()
            local v1265, v1266
            if not v1003[1] then
                v963[1]("RBXScriptSignal hook. [0x192]")
                return
            else
                return
            end
        end
        local v1004, v1005
        local function setup_blacklist_monitor()
            local function on_descendant_added_blacklist(p1620)
                local function check_blacklisted_method()
                    local v711, v712
                    v712 = v999[1]
                    v712 = v712(p1620[1])
                    if not v712 then
                        v963[1]("Blacklisted method. [0x1]")
                        return
                    else
                        return
                    end
                end
                local v1622, v1623
                p1620 = { [3] = 1, [1] = p1620 }
                p1620[2] = p1620
                v1003[1] = true
                v1622 = v956[1]["find"]
                v1623 = v1005[1]
                v1622 = v1622(v1623, p1620[1]["ClassName"])
                if v1622 then
                    while true do
                        v966[1]["defer"](check_blacklisted_method)
                        if 205 <= 138 then

                        else
                            return
                        end
                    end
                end
                return
            end
            local v1418, v1419, v1420, v1421, v1422, v1423, v1424, v1425, v1426
            while true do
                v1425 = v957[1]
                v1426 = v964[1]
                v1418 = "BlacklistMethods"
                v1424 = v956[1]["insert"]
                v1426 = v1426(v1418)
                v1424(v1425, v1426)
                v1424 = { [3] = 1, [1] = v952[1] }
                v1424[2] = v1424
                v1425 = { [3] = 1, [1] = "DescendantAdded" }
                v1425[2] = v1425
                v1426 = { [3] = 1, [1] = "RBXScriptSignal" }
                v1426[2] = v1426
                v1419 = u950:signal_connect_wrapper({ v955, v1424, v963, v1425, v962, v958, v1426, v967, v961 })
                v1418 = v961[1]
                v1420 = 49
                v1421 = 61
                v1418, v1419 = v1418(v1419)
                if not v1418 then
                    if v1419 then
                        v963[1](v1419)
                    else
                        v963[1]("Unknown.")
                    end
                end
                if v1420 <= v1421 then
                    break
                end
            end
            v952[1]["descendantAdded"].Connect(v952[1]["descendantAdded"], on_descendant_added_blacklist)
            return
        end
        local v1006 = nil
        local function encode_dotted_byte_string(p864)
            local v865 = 235
            local v866, v867, v868, v869, v870, v871, v872, v873, v874, v875, v876, v877, v878, v879, v880, v881, v882
            while true do
                local v883
                if v865 > 141 then
                    if v865 < 220 then
                        if v865 >= 184 then
                            if v865 > 184 then
                                return v866
                            end
                            v883 = "%03d."
                            v869 = v867["format"]
                            v865 = 222 - v865
                            v870 = v868
                        else
                            v870 = v869(v867, v870)
                            v865 = v870 == nil and 355 - v865 or 394 - v865
                            v871 = v870
                            v883 = v867
                        end
                    elseif v865 < 232 then
                        if v865 <= 220 then
                            v868 = v868(v869, v867)
                            v865 = 184
                            v883 = v995[1]
                        else
                            v865 = 24860 / v865
                            v877 = v995[1]["byte"]
                            v878 = v871
                            v883 = v867
                            v882 = 18
                        end
                    elseif v865 <= 232 then
                        v872 = v872(v873, v874)
                        v880 = v1006[1]
                        v873 = tostring
                        v865 = v875 < v876 and 118 or 235
                        v883 = v867
                    else
                        v865 = 220
                        v868 = v1006[1]["random"]
                        v879 = 78
                        v866 = ""
                        v883 = 35
                        v869 = 5
                        v875 = 183
                    end
                elseif v865 < 118 then
                    if v865 >= 110 then
                        if v865 > 110 then
                            local v884, v885, v886 = v869(v867, v870)
                            local v887
                            v869, v883, v887 = u950.generic_iterator(v884, v885, v886)
                            v870 = v869(v883, v887)
                            v865 = v870 == nil and 303 - v865 or 26216 / v865
                            v871 = v870
                        else
                            v877 = v877(v878)
                            v873 = 256
                            v872 = v877 + v868
                            v878 = v872 % v873
                            v865 = v873 < v879 and 118 or 141
                            v883 = v867
                        end
                    elseif v865 > 38 then
                        v865 = v865 + 59
                        v874 = u950.box_values(v874(v880, v881))
                        v883 = v867
                    else
                        local v888 = v869(v867, v870)
                        v883 = v995[1]
                        v866 = v866 .. v888
                        v869 = v883["gmatch"]
                        v865 = v879 < v875 and 177 - v865 or 7106 / v865
                    end
                elseif v865 >= 139 then
                    if v865 > 139 then
                        v865 = 373 - v865
                        v873 = "%03d."
                        v872 = v995[1]["format"]
                        v883 = v867
                        v874 = v878
                    else
                        v865 = 116
                        v883 = p864
                        v879 = 208
                        v876 = 214
                        v875 = 74
                        v870 = "."
                    end
                elseif v865 <= 118 then
                    v865 = v865 + -53
                    v874 = v880["random"]
                    v883 = v867
                    v880 = 10
                    v881 = 99
                else
                    v873 = v873(u950.unbox_values(v874))
                    v874 = v872 .. v873
                    v866 = v866 .. v874
                    v865 = v882 < v881 and 168 or 235
                    v883 = v867
                end
                v867 = v883
            end
        end
        local v1007, v1008
        local function monitor_error_signals()
            local function validate_error_source(p1530, p1531, p1532)
                local function get_instance_full_name()
                    local v449 = p1532[1]
                    return v449.GetFullName(v449)
                end
                local v1534, v1535, v1536, v1537, v1538, v1539, v1540
                while true do
                    p1532 = { [3] = 1, [1] = p1532 }
                    p1532[2] = p1532
                    v1538 = get_instance_full_name
                    v1537 = v961[1]
                    v1537 = v1537(v1538)
                    if not v1537 then
                        v1536 = "changelogs:"
                        v1534 = p1530.find
                        v1535 = p1530
                        v1539 = 126
                        v1540 = 93
                        v1534 = v1534(v1535, v1536)
                        if not v1534 then
                            v963[1]("Unknown string. [0x1]")
                            if v1539 <= v1540 then

                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                end
            end
            local state = 119
            local v1341, v1342, v1343, v1344, v1345, v1346, v1347, v1348, v1349
            -- de-flattened dispatcher: 27 states (10, 12, 16, 28, 29, 30, 39, 40, 41, 76, 77, 98, 119, 123, 142, 143, 151, 170, 179, 189, 191, 206, 215, 216, 217, 238, 243)
            -- genuine detection loop (not a linear chain); entry state 119
            -- firing order (state -> successor; | = runtime branch):
            --   10->216, 12->151, 16->217|143, 28->ret, 29->77, 30->76, 39->143, 40->98
            --   41->170|29, 76->12|143, 77->10, 98->238, 119->40, 123->243, 142->123|189, 143->215
            --   151->142|28, 170->39, 179->16, 189->206, 191->179, 206->12|217, 215->41, 216->142|12
            --   217->30|170, 238->191, 243->189
            -- loop back-edge(s): 206->12, 206->217, 39->143; return state(s): 28
            while true do
                if state == 10 then
                    v1348 = v1008[1]["Error"]
                    state = 216
                    v1343 = v1348.Connect
                    v1349 = v1342
                elseif state == 12 then
                    state = 151
                    v1343 = v966[1]["wait"]
                    v1348 = 5
                    v1344 = 161
                    v1345 = 180
                elseif state == 16 then
                    v1348, v1349 = v1348(v1349)
                    v1346 = not v1348
                    if v1346 then
                        state = 217
                    else
                        state = 143
                    end
                elseif state == 28 then
                    return
                elseif state == 29 then
                    local v1350 = v1008[1]
                    v1343 = u950.noop_la
                    v1342 = v1350["Error"]
                    state = 77
                    v1341 = v1342.Connect
                    v1344 = 124
                    v1345 = 136
                elseif state == 30 then
                    state = 76
                    v1346 = v963[1]
                    v1347 = v1349
                elseif state == 39 then
                    state = 143
                    v1346(v1347)
                elseif state == 40 then
                    state = 98
                    v1343 = v1343(v1348)
                elseif state == 41 then
                    v1341(v1342, v1343)
                    if v1344 <= v1345 then
                        state = 170
                    else
                        state = 29
                    end
                elseif state == 76 then
                    v1346(v1347)
                    if v1345 < v1344 then
                        state = 12
                    else
                        state = 143
                    end
                elseif state == 77 then
                    state = 10
                    v1341(v1342, v1343)
                    v1342 = validate_error_source
                    v1341 = nil
                elseif state == 98 then
                    state = 238
                    v1341(v1342, v1343)
                elseif state == 119 then
                    state = 40
                    v1342 = v957[1]
                    v1341 = v956[1]["insert"]
                    v1348 = "RBXScriptSignality"
                    v1343 = v964[1]
                    v1344 = 13
                    v1345 = 107
                elseif state == 123 then
                    v1343 = v1341.Disconnect
                    state = 243
                    v1348 = v1341
                elseif state == 142 then
                    if v1341 then
                        state = 123
                    else
                        state = 189
                    end
                elseif state == 143 then
                    state = 215
                    v1344 = 202
                    v1345 = 147
                elseif state == 151 then
                    v1343 = v1343(v1348)
                    if v1343 then
                        state = 142
                    else
                        state = 28
                    end
                elseif state == 170 then
                    state = 39
                    v1346 = v963[1]
                    v1347 = "Unknown."
                elseif state == 179 then
                    v1341 = { [3] = 1, [1] = v1341 }
                    state = 16
                    v1341[2] = v1341
                    v1342 = { [3] = 1, [1] = v1342 }
                    v1342[2] = v1342
                    v1343 = { [3] = 1, [1] = v1343 }
                    v1343[2] = v1343
                    v1349 = u950:signal_connect_wrapper({ v955, v1341, v963, v1342, v962, v958, v1343, v967, v961 })
                    v1348 = v961[1]
                elseif state == 189 then
                    state = 206
                    v1348 = v1008[1]["Error"]
                    v1343 = v1348.Connect
                    v1349 = v1342
                    v1341 = nil
                elseif state == 191 then
                    state = 179
                    v1341 = v1341(v1342, v1343)
                    v1343 = "RBXScriptSignal"
                    v1342 = "Error"
                elseif state == 206 then
                    v1341 = v1343(v1348, v1349)
                    if v1344 <= v1345 then
                        state = 12
                    else
                        state = 217
                    end
                    v1343 = v1341
                elseif state == 215 then
                    state = 41
                    local v1352 = v1008[1]
                    v1343 = u950.noop_ja
                    v1342 = v1352["Error"]
                    v1341 = v1342.Connect
                elseif state == 216 then
                    v1341 = v1343(v1348, v1349)
                    if v1345 <= v1344 then
                        state = 142
                    else
                        state = 12
                    end
                    v1343 = v1341
                elseif state == 217 then
                    if v1349 then
                        state = 30
                    else
                        state = 170
                    end
                elseif state == 238 then
                    v1343 = "ScriptContext"
                    v1342 = v952[1]
                    state = 191
                    v1341 = v1342.GetService
                elseif state == 243 then
                    state = 189
                    v1343(v1348)
                end
            end
        end
        local v1009, v1010
        local function wait_loop_enabled_check()
            local v1569, v1570
            while true do
                v1569 = v966[1]["wait"]
                v1570 = 5
                v1569 = v1569(v1570)
                if v1569 then
                    v1569 = v1010[1]
                else
                    return
                end
            end
        end
        local function report_larp_2_3()
            local v277, v278, v279, v280
            if not v1010[1]["Enabled"] then
                v279 = 149
                v280 = 105
                v963[1]("larp #2")
                if v279 <= v280 then
                    v963[1]("larp #3")
                    return
                else
                    if v1010[1]["Disabled"] then
                        v963[1]("larp #3")
                        return
                    else
                        return
                    end
                end
            else
                v279 = 149
                v280 = 105
                if v1010[1]["Disabled"] then
                    v963[1]("larp #3")
                    return
                else
                    return
                end
            end
        end
        local v1011, v1012
        local function setup_destroying_monitor()
            local v36, v37, v38, v39, v40, v41, v42, v43, v44
            v37 = v1010[1]
            v38 = v1012[1]
            v39 = 222
            v40 = 195
            local v49 = v38()
            v37["Name"] = v49
            v37 = v37["Parent"]
            v38 = v1012[1]
            local v45 = v38()
            v37["Name"] = v45
            v38 = "Destroying"
            v36 = "RBXScriptSignal"
            v37 = { [3] = 1, [1] = v1010[1] }
            v37[2] = v37
            if v39 <= v40 then
                v963[1](v42)
            else
                v38 = { [3] = 1, [1] = v38 }
                v38[2] = v38
                v36 = { [3] = 1, [1] = v36 }
                v36[2] = v36
                v41 = v961[1]
                v42 = u950:signal_connect_wrapper({ v955, v37, v963, v38, v962, v958, v36, v967, v961 })
                v39 = 1
                v40 = 99
                v41, v42 = v41(v42)
                if not v41 then
                    if v42 then
                        v963[1](v42)
                    else
                        v963[1]("Unknown.")
                    end
                end
                while true do
                    if v39 <= v40 then
                        break
                    end
                end
                v36 = "function"
                v37 = { [3] = 1, [1] = v1010[1] }
                v37[2] = v37
                v38 = { [3] = 1, [1] = "GetPropertyChangedSignal" }
                v38[2] = v38
                v36 = { [3] = 1, [1] = v36 }
                v36[2] = v36
                v41 = v961[1]
                v42 = u950:signal_connect_wrapper({ v955, v37, v963, v38, v962, v958, v36, v967, v961 })
                v41, v42 = v41(v42)
                if not v41 then
                    if v42 then
                        v963[1](v42)
                    else
                        v963[1]("Unknown.")
                    end
                end
            end
            return
        end
        local v1013, v1014
        local function spawn_actor_detection()
            local v247, v248, v249, v250, v251, v252
            while true do
                v251 = v964[1]
                v248 = v957[1]
                v247 = v956[1]["insert"]
                v252 = "ngl imma take a nap lmk"
                v249 = 169
                v250 = 166
                v251 = v251(v252)
                v247(v248, v251)
                v247 = v966[1]["spawn"]
                v248 = u950:main_ac_actor_detection({ v961, v1011, v1014, v1012, v977, v958, v967, v962, v963, v955 })
                v247(v248)
                v248 = v966[1]
                v247 = v248["spawn"]
                if v249 <= v250 then

                else
                    break
                end
            end
            v248 = u950:localscript_spawn_check({ v1012, v952, v977, v1013, v966 })
            v247(v248)
            return
        end
        local v1015, v1016, v1017, v1018
        -- de-flattened dispatcher: 120 states (0, 1, 2, 4, 7, 14, 15, 22, 23, 24, 25, 26, 27, 33, 35, 36, 37, 38, 41, 42, 43, 44, 50, 51, 55, 56, 58, 61, 62, 64, 66, 72, 74, 75, 76, 77, 79, 80, 81, 84, 87, 88, 90, 92, 94, 96, 97, 98, 99, 100, 101, 102, 104, 105, 107, 108, 109, 110, 115, 121, 123, 124, 125, 126, 129, 130, 132, 133, 137, 140, 142, 145, 150, 151, 153, 154, 155, 160, 164, 165, 170, 171, 173, 175, 176, 180, 184, 185, 188, 189, 191, 192, 195, 196, 199, 205, 207, 210, 212, 213, 218, 219, 221, 223, 227, 228, 230, 231, 232, 233, 234, 236, 238, 239, 244, 246, 248, 250, 251, 252)
        -- genuine detection loop (not a linear chain); entry state 15
        -- firing order (state -> successor; | = runtime branch):
        --   0->27, 1->42, 2->37, 4->94, 7->41, 14->81|195, 15->92, 22->110
        --   23->151|184, 24->58, 25->26|33, 26->110|228, 27->79, 33->160, 35->150, 36->153
        --   37->132, 38->199|55, 41->137, 42->ret, 43->232|205, 44->24|105, 50->192|140, 51->154
        --   55->38, 56->246, 58->109|105, 61->191, 62->80|129, 64->23, 66->133, 72->195|129
        --   74->84, 75->0, 76->66, 77->170, 79->121, 80->196, 81->99, 84->176
        --   87->233, 88->185, 90->151, 92->248, 94->180, 96->221, 97->219|210, 98->61
        --   99->244, 100->227, 101->72, 102->74, 104->101, 105->223, 107->96, 108->64
        --   109->165, 110->50, 115->230, 121->100, 123->76, 124->62, 125->80|87, 126->142|110
        --   129->252, 130->14, 132->234, 133->35, 137->2, 140->44, 142->22, 145->124
        --   150->239, 151->102, 153->126|199, 154->171, 155->33|221, 160->123, 164->90, 165->207|124
        --   170->55, 171->36|2, 173->109, 175->75, 176->188, 180->164, 184->88, 185->125
        --   188->213, 189->25, 191->250|94, 192->251, 195->155, 196->129, 199->175, 205->123|232
        --   207->145, 210->173, 212->43, 213->218, 218->238, 219->212, 221->231, 223->210|109
        --   227->108|7, 228->51, 230->97, 231->4, 232->189, 233->77, 234->107, 236->115
        --   238->98, 239->236, 244->56, 246->108, 248->104, 250->1, 251->140, 252->130|81
        -- loop back-edge(s): 90->151, 125->80, 227->108, 38->55, 14->195, 25->33, 205->123; return state(s): 42
        while true do
            if state == 0 then
                state = 27
                v965(v959)
                v965 = v966[1]["spawn"]
                v959 = u950:noclip_detection({ v960, v964, v957, v966, v956, v967, v958, v963, v985, v961, v962, v955, v977 })
            elseif state == 1 then
                state = 42
                v980(v981, v983, v984)
            elseif state == 2 then
                state = 37
                v959 = v966[1]["spawn"]
                v980 = u950:anticheat_gui_setup({ v952, v978, v957, v979, v956, v958, v962, v955, v977, v960, v966, v961, v967, v964, v963 })
            elseif state == 4 then
                v980(v981)
                v980 = v966[1]["spawn"]
                state = 94
                v981 = u950:saveinstance_detection_2({ v961, v964, v957, v952, v956, v982, v967, v962, v966, v955, v958, v963, v977 })
            elseif state == 7 then
                state = 41
                v959 = v966[1]["spawn"]
                v980 = u950.noop_x
                v965 = 0
            elseif state == 14 then
                v972(v973)
                if v974 <= v975 then
                    state = 81
                else
                    state = 195
                end
            elseif state == 15 then
                state = 92
                v993 = { [3] = 1, [1] = getfenv }
                v993[2] = v993
                v1010 = script["Parent"]
                v1012 = "ac"
                v1015 = v1010.WaitForChild
            elseif state == 22 then
                state = 110
                v972(v973)
            elseif state == 23 then
                v957 = v957(v976, u950.unbox_values(v964))
                if v974 <= v975 then
                    state = 151
                else
                    state = 184
                end
                v973 = v957
            elseif state == 24 then
                state = 58
                v972 = v963[1]
                v973 = "Dete\0cted - Tamp\0ering [0x3]"
            elseif state == 25 then
                v953 = { [3] = 1, [1] = print }
                v953[2] = v953
                v998 = { [3] = 1, [1] = warn }
                v998[2] = v998
                v991 = { [3] = 1, [1] = gcinfo }
                v991[2] = v991
                if v968 < v969 then
                    state = 26
                else
                    state = 33
                end
            elseif state == 26 then
                v955 = { [3] = 1, [1] = typeof }
                v955[2] = v955
                v990 = { [3] = 1, [1] = xpcall }
                v990[2] = v990
                v987 = { [3] = 1, [1] = getmetatable }
                v987[2] = v987
                if v970 <= v971 then
                    state = 110
                else
                    state = 228
                end
            elseif state == 27 then
                state = 79
                v965(v959)
                v965 = v966[1]["spawn"]
                v959 = setup_walkspeed_monitor
            elseif state == 33 then
                v982 = v952[1].FindService
                state = 160
                v1007 = v952[1]
            elseif state == 35 then
                v1009 = v952[1].FindService
                state = 150
                v960 = v952[1]
            elseif state == 36 then
                state = 153
                local v1019 = { [3] = 1, [1] = false }
                local function kick_player(p336)
                    local v337 = 5
                    local v338, v339, v340, v341, v342, v343, v344, v345
                    while true do
                        local v346
                        if v337 > 128 then
                            if v337 < 216 then
                                v337 = 237
                                v346 = v338.FindService
                            elseif v337 > 216 then
                                v346 = v338(v339, v340)
                                v338 = "You were kicked for: "
                                v343 = v346["LocalPlayer"]
                                v340 = p336 .. " | Pritiot's Secure Anticheat"
                                v337 = v341 < v342 and 216 or 418 - v337
                            else
                                v337 = 30
                                v338 = v339 .. v340
                                v346 = v343
                                v343 = v343.Kick
                            end
                        elseif v337 >= 30 then
                            if v337 > 70 then
                                v337 = 8960 / v337
                                v343 = v953[1]
                                v346 = "dete\0cted: " .. p336
                                v338 = v339
                            else
                                if v337 <= 30 then
                                    v343(v338, v339)
                                    return
                                end
                                v343(v338)
                                v337 = v342 <= v341 and v337 + 146 or 27
                                v346 = v338
                                v338 = v339
                            end
                        elseif v337 > 5 then
                            v340 = "Players\0\0\0\0\0\0\0"
                            v346 = v952[1]
                            v337 = v344 < v345 and 181 or 128
                            v338 = v339
                            v341 = 118
                            v342 = 193
                        else
                            v343 = nil
                            v1019[1] = true
                            v337 = p336 ~= v343 and 128 or 27
                            v346 = v338
                            v338 = v339
                            v344 = 16
                            v345 = 255
                            v341 = 159
                            v342 = 204
                        end
                        v339 = v338
                        v338 = v346
                    end
                end
                v1019[2] = v1019
                v963 = { [3] = 1, [1] = kick_player }
                v963[2] = v963
                v972 = v955[1]
                v973 = v954
                v971 = 151
                v974 = 251
                v970 = 5
                v975 = 16
            elseif state == 37 then
                state = 132
                v959(v980)
                v980 = run_metamethod_mismatch_check
                v959 = v966[1]["spawn"]
            elseif state == 38 then
                v1002[6] = v1003
                v1002[11] = v983
                v1002[1] = v1000
                v1002[3] = v962
                v1002[9] = v980
                v1002[10] = v981
                v1002[4] = v967
                v1002[7] = v965
                v1002[8] = v959
                v1002[14] = "SelectionSphere"
                v1002[12] = v984
                v1002[13] = v1001
                v1002[5] = v958
                v1002[2] = v999
                v1002[15] = "Highlight"
                v1005 = { [3] = 1, [1] = v1002 }
                v1005[2] = v1005
                v1000 = {}
                if v975 <= v974 then
                    state = 199
                else
                    state = 55
                end
                v1002 = v1000
            elseif state == 41 then
                state = 137
                v959(v980)
                v980 = probe_players_service_call
                v959 = v966[1]["spawn"]
            elseif state == 42 then
                return
            elseif state == 43 then
                v986 = v986()
                if v968 <= v969 then
                    state = 232
                else
                    state = 205
                end
            elseif state == 44 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 24
                else
                    state = 105
                end
            elseif state == 50 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 192
                else
                    state = 140
                end
            elseif state == 51 then
                state = 154
                v989 = { [3] = 1, [1] = coroutine }
                v989[2] = v989
                v961 = { [3] = 1, [1] = wrap_coroutine_resume }
                v961[2] = v961
                v966 = task
            elseif state == 55 then
                v959 = "AngularVelocity"
                v984 = "RocketPropulsion"
                v965 = "VectorForce"
                v981 = "AlignPosition"
                v1001 = "SelectionBox"
                state = 38
                v983 = "AlignOrientation"
                v980 = "LinearVelocity"
                v968 = 11
                v969 = 111
            elseif state == 56 then
                state = 246
                v972 = v988(v957, u950.unbox_values(v976))
                v988 = v972
            elseif state == 58 then
                v972(v973)
                if v974 < v975 then
                    state = 109
                else
                    state = 105
                end
            elseif state == 61 then
                state = 191
                v980(v981)
                v980 = v966[1]["spawn"]
                v981 = check_rbxscriptsignal_hook
            elseif state == 62 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 80
                else
                    state = 129
                end
            elseif state == 64 then
                state = 23
                v964 = u950.box_values(v964(v1004, v1005))
            elseif state == 66 then
                v1009 = v952[1]
                state = 133
                v1008 = v952[1].FindService
                v968 = 241
                v969 = 102
            elseif state == 72 then
                v952 = { [3] = 1, [1] = v952 }
                v952[2] = v952
                v985 = { [3] = 1, [1] = workspace }
                v985[2] = v985
                v1007 = "Players\0\0\0\0\0\0\0"
                if v974 < v975 then
                    state = 195
                else
                    state = 129
                end
            elseif state == 74 then
                v980(v981)
                state = 84
                v980 = v1010[1]["Destroying"]
            elseif state == 75 then
                state = 0
                v959 = setup_blacklist_monitor
            elseif state == 76 then
                v1007 = v1007(v1008, v1009)
                state = 66
                v960 = "ScriptContext\0\0\0\0\0\0\0"
            elseif state == 77 then
                v964(v1004)
                v964 = { [3] = 1, [1] = encode_dotted_byte_string }
                state = 170
                v964[2] = v964
                v1004 = shift_string_bytes
            elseif state == 79 then
                state = 121
            elseif state == 80 then
                state = 196
                v973 = "Dete\0cted - Tamp\0ering [0x6]"
                v972 = v963[1]
            elseif state == 81 then
                v988 = v994[1]
                v964 = clear_mainloop_sentinel
                v976 = v990[1]
                state = 99
                v973 = v964
                v957 = 2
                v974 = 166
                v975 = 56
            elseif state == 84 then
                local Connect = v980.Connect
                state = 176
                v983 = report_larp_1
                v981 = v980
                v980 = Connect
            elseif state == 87 then
                state = 233
                v988 = { [3] = 1, [1] = v988 }
                v988[2] = v988
                v976 = {}
                v957 = { [3] = 1, [1] = v976 }
                v957[2] = v957
                v964 = {}
            elseif state == 88 then
                state = 185
                v1002 = probe_caller_info_mainloop
                v1005 = v957
            elseif state == 90 then
                state = 151
                v980(v981)
            elseif state == 92 then
                state = 248
                v968 = 211
                v969 = 29
            elseif state == 94 then
                state = 180
            elseif state == 96 then
                state = 221
                v959(v980)
                v959 = v966[1]["spawn"]
                v980 = monitor_error_signals
            elseif state == 97 then
                v1011 = { [3] = 1, [1] = v1011(v979, v986) }
                v1011[2] = v1011
                v1013 = "UserInputService\0\0\0\0\0\0\0"
                if v975 < v974 then
                    state = 219
                else
                    state = 210
                end
            elseif state == 98 then
                state = 61
            elseif state == 99 then
                state = 244
                v1004 = probe_caller_info_mainloop
            elseif state == 100 then
                v965(v959)
                state = 227
                v959 = check_gravity_tamper
                v965 = v966[1]["spawn"]
            elseif state == 101 then
                v1010 = { [3] = 1, [1] = script }
                v1010[2] = v1010
                local v1022 = u950.random_char_pick
                state = 72
                v1012 = { [3] = 1, [1] = v1022 }
                v1012[2] = v1012
                v952 = game
                v974 = 131
                v975 = 171
            elseif state == 102 then
                state = 74
                v980(v981)
                v980 = v966[1]["spawn"]
                v981 = setup_destroying_monitor
            elseif state == 104 then
                local v1023 = "Parent"
                state = 101
                v1010[v1023] = v1012
                script = v1015
            elseif state == 105 then
                v973 = task
                state = 223
                v972 = v955[1]
            elseif state == 107 then
                state = 96
                v959(v980)
                v959 = v966[1]["spawn"]
                v980 = spawn_actor_detection
            elseif state == 108 then
                state = 64
                v1005 = probe_caller_info_mainloop
                v1004 = v988
            elseif state == 109 then
                state = 165
                v973 = debug
                v972 = v955[1]
            elseif state == 110 then
                state = 50
                v973 = table
                v972 = v955[1]
            elseif state == 115 then
                state = 230
                v1014 = { [3] = 1, [1] = v1014(v1011, v979) }
                v1014[2] = v1014
                v986 = "ReplicatedStorage\0\0\0\0\0\0\0"
            elseif state == 121 then
                v965(v959)
                v965 = v966[1]["spawn"]
                state = 100
                v959 = u950:anti_kick_guard({ v961, v964, v957, v966, v956, v960, v985, v977 })
            elseif state == 123 then
                v1007 = v952[1].FindService
                state = 76
                v1008 = v952[1]
            elseif state == 124 then
                state = 62
                v973 = math
                v972 = v955[1]
            elseif state == 125 then
                v976 = v976(v964, u950.unbox_values(v1004))
                if v968 <= v969 then
                    state = 80
                else
                    state = 87
                end
                v988 = v976
            elseif state == 126 then
                v973 = "table"
                if v972 ~= v973 then
                    state = 142
                else
                    state = 110
                end
            elseif state == 129 then
                v972 = v955[1]
                state = 252
                v973 = string
                v968 = 181
                v969 = 56
                v974 = 112
                v975 = 112
            elseif state == 130 then
                v972 = v963[1]
                state = 14
                v973 = "Dete\0cted - Tamp\0ering [0x7]"
            elseif state == 132 then
                v959(v980)
                state = 234
                v959 = v966[1]["spawn"]
            elseif state == 133 then
                v1008 = { [3] = 1, [1] = v1008(v1009, v960) }
                state = 35
                v1008[2] = v1008
                v1014 = "ContentProvider\0\0\0\0\0\0\0"
            elseif state == 137 then
                state = 2
                v959(v980)
            elseif state == 140 then
                state = 44
                v972 = v955[1]
                v973 = coroutine
            elseif state == 142 then
                v973 = "Dete\0cted - Tamp\0ering [0x1]"
                state = 22
                v972 = v963[1]
            elseif state == 145 then
                state = 124
                v972(v973)
            elseif state == 150 then
                v1009 = { [3] = 1, [1] = v1009(v960, v1014) }
                v1009[2] = v1009
                state = 239
                v960 = { [3] = 1, [1] = v1016["LocalPlayer"] }
                v960[2] = v960
            elseif state == 151 then
                v981 = u950:remote_metatable_bait({ v1011, v964, v957, v966, v956, v961, v963, v977, v996 })
                state = 102
                v980 = v966[1]["spawn"]
            elseif state == 153 then
                v972 = v972(v973)
                if v969 < v968 then
                    state = 126
                else
                    state = 199
                end
            elseif state == 154 then
                state = 171
                v966 = { [3] = 1, [1] = v966 }
                v966[2] = v966
                v1006 = { [3] = 1, [1] = math }
                v1006[2] = v1006
                v995 = { [3] = 1, [1] = string }
                v995[2] = v995
                v992 = { [3] = 1, [1] = debug }
                v992[2] = v992
                v974 = 79
                v975 = 168
            elseif state == 155 then
                v1016 = v1016(v982, v1007)
                v1008 = "RunService\0\0\0\0\0\0\0"
                if v969 <= v968 then
                    state = 33
                else
                    state = 221
                end
            elseif state == 160 then
                v982 = { [3] = 1, [1] = v982(v1007, v1008) }
                v982[2] = v982
                state = 123
                v1009 = "LogService\0\0\0\0\0\0\0"
            elseif state == 164 then
                v980(v981)
                v980 = v966[1]["spawn"]
                state = 90
                v981 = setup_terrain_xray_monitor
            elseif state == 165 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 207
                else
                    state = 124
                end
            elseif state == 170 then
                state = 55
                v958 = "BodyThrust"
                v999 = "BodyGyro"
                v1000 = "BodyVelocity"
                v962 = "BodyForce"
                v967 = "BodyAngularVelocity"
                v1003 = "BodyPosition"
                v1002 = {}
            elseif state == 171 then
                v997 = { [3] = 1, [1] = v993[1] }
                v997[2] = v997
                v1018 = { [3] = 1, [1] = error }
                v1018[2] = v1018
                v994 = { [3] = 1, [1] = select }
                v994[2] = v994
                if v974 < v975 then
                    state = 36
                else
                    state = 2
                end
            elseif state == 173 then
                state = 109
                v972(v973)
            elseif state == 175 then
                v967 = { [3] = 1, [1] = v967 }
                v967[2] = v967
                v958 = { [3] = 1, [1] = check_function_environment }
                v958[2] = v958
                state = 75
                v1003 = { [3] = 1, [1] = false }
                v1003[2] = v1003
                v965 = v966[1]["spawn"]
            elseif state == 176 then
                v980(v981, v983)
                v980 = v1010[1].GetPropertyChangedSignal
                state = 188
                v981 = v1010[1]
                v983 = "Enabled"
            elseif state == 180 then
                v980(v981)
                v981 = spawn_infinite_yield_check
                state = 164
                v980 = v966[1]["spawn"]
            elseif state == 184 then
                state = 88
                v973 = { [3] = 1, [1] = v973 }
                v973[2] = v973
                v976 = v994[1]
                v957 = call_mainloop_sentinel
                v1004 = v990[1]
                v964 = 2
            elseif state == 185 then
                state = 125
                v1004 = u950.box_values(v1004(v1005, v1002))
            elseif state == 188 then
                state = 213
                v980 = v980(v981, v983)
                v983 = report_larp_2_3
            elseif state == 189 then
                state = 25
                v1013 = { [3] = 1, [1] = v1013(v1017, v978) }
                v1013[2] = v1013
                v1017 = v960[1]["Kick"]
                v978 = { [3] = 1, [1] = ipairs }
                v978[2] = v978
            elseif state == 191 then
                v980(v981)
                v1010[1]["Archivable"] = false
                v980 = "rbxassetid://0"
                if v968 <= v969 then
                    state = 250
                else
                    state = 94
                end
            elseif state == 192 then
                v972 = v963[1]
                state = 251
                v973 = "Dete\0cted - Tamp\0ering [0x2]"
            elseif state == 195 then
                v982 = v952[1]
                state = 155
                v1016 = v952[1].FindService
                v974 = 110
                v975 = 24
            elseif state == 196 then
                state = 129
                v972(v973)
            elseif state == 199 then
                v1002 = { [3] = 1, [1] = v1002 }
                v1002[2] = v1002
                v1000 = mark_vehicle_flag
                v999 = { [3] = 1, [1] = is_vehicle_descendant }
                state = 175
                v999[2] = v999
                v962 = { [3] = 1, [1] = check_assert_hooks }
                v962[2] = v962
                v967 = is_c_function_source
            elseif state == 205 then
                v978 = "HttpService\0\0\0\0\0\0\0"
                if v974 < v975 then
                    state = 123
                else
                    state = 232
                end
                v968 = 66
                v969 = 251
            elseif state == 207 then
                v972 = v963[1]
                state = 145
                v973 = "Dete\0cted - Tamp\0ering [0x5]"
            elseif state == 210 then
                state = 173
                v973 = "Dete\0cted - Tamp\0ering [0x4]"
                v972 = v963[1]
            elseif state == 212 then
                state = 43
                v979 = { [3] = 1, [1] = v979(v986, v1013) }
                v979[2] = v979
                v986 = Stats
            elseif state == 213 then
                state = 218
                v981 = v980
                v980 = v980.Connect
            elseif state == 218 then
                state = 238
                v980(v981, v983)
                v980 = v966[1]["spawn"]
                v981 = setup_script_environment
            elseif state == 219 then
                v979 = v952[1].FindService
                state = 212
                v986 = v952[1]
                v974 = 212
                v975 = 112
            elseif state == 221 then
                state = 231
            elseif state == 223 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 210
                else
                    state = 109
                end
            elseif state == 227 then
                v965(v959)
                if v971 < v970 then
                    state = 108
                else
                    state = 7
                end
            elseif state == 228 then
                state = 51
                v996 = { [3] = 1, [1] = setmetatable }
                v996[2] = v996
                v954 = os
                v956 = { [3] = 1, [1] = table }
                v956[2] = v956
                v977 = { [3] = 1, [1] = Instance }
                v977[2] = v977
                v968 = 89
                v969 = 48
            elseif state == 230 then
                state = 97
                v979 = v952[1]
                v1011 = v952[1].FindService
                v971 = 135
                v970 = 147
            elseif state == 231 then
                v959(v980)
                v980 = v966[1]["spawn"]
                state = 4
                v981 = wait_three_seconds
                v959 = 0
            elseif state == 232 then
                state = 189
                v1013 = v952[1].FindService
                v1017 = v952[1]
            elseif state == 233 then
                state = 77
                v1004 = wait_loop_enabled_check
                v976 = v964
                v964 = v966[1]["spawn"]
                v974 = 205
                v975 = 33
            elseif state == 234 then
                state = 107
                v980 = build_asset_blacklist
            elseif state == 236 then
                state = 115
                v1011 = v952[1]
                v1014 = v952[1].FindService
            elseif state == 238 then
                v980(v981)
                state = 98
                v981 = wait_then_clear_list
                v980 = v966[1]["spawn"]
            elseif state == 239 then
                state = 236
                v979 = "ReplicatedFirst\0\0\0\0\0\0\0"
            elseif state == 244 then
                state = 56
                v976 = u950.box_values(v976(v964, v1004))
            elseif state == 246 then
                state = 108
                v972 = { [3] = 1, [1] = v972 }
                v972[2] = v972
                v964 = v990[1]
                v988 = read_mainloop_sentinel
                v957 = v994[1]
                v976 = 2
            elseif state == 248 then
                v1015 = v1015(v1010, v1012)
                state = 104
                script["Parent"]["Parent"] = nil
                v1010 = script
                v1012 = nil
            elseif state == 250 then
                local v1025 = v1010[1]
                local v1026 = "LinkedSource"
                state = 1
                v1025[v1026] = v980
                v983 = "\n             .__  __  .__        __\n_____________|__|/  |_|__| _____/  |_\n\\____ \\_  __ \\  \\   __\\  |/  _ \\   __\\\n|  |_> >  | \\/  ||  | |  (  <_> )  |  \n|   __/|__|  |__||__| |__|\\____/|__|\n|__|\n\nchangelogs:\n* v0.21 [i skipped a few because i said so]\n\n# Client\n+ Fixed issues.\n\n# Server\n+ What is the server\n\n"
                v980 = v966[1]["spawn"]
                v981 = v1018[1]
                v984 = 0
            elseif state == 251 then
                state = 140
                v972(v973)
            elseif state == 252 then
                v972 = v972(v973)
                v973 = "table"
                if v972 ~= v973 then
                    state = 130
                else
                    state = 81
                end
            end
        end
    end
end
env.humanoid_property_monitor = function(u1027, u1028)
    -- env.humanoid_property_monitor  (original key: X)
    -- kind: closure_builder
    -- Monitors humanoid properties for tampering.
    return function(p1029)
        local state = 95
        local v1031 = nil
        local function check_hip_height_tamper()
            local v1114, v1115, v1116, v1117
            local v1118 = v1031[1]
            v1116 = 224
            v1117 = 219
            if v1118["hipHeight"] ~= v1118["HipHeight"] then
                u1028[2][1]("Nice change. [0x1]")
                if v1116 < v1117 then

                else
                    v1116 = 59
                    v1117 = 132
                    if v1031[1]["hipheight"] ~= nil then
                        u1028[2][1]("Nice change. [0x3]")
                    end
                    if 5 < v1031[1]["HipHeight"] then
                        while true do
                            u1028[2][1]("Unauthorized action [0x3]")
                            if v1117 <= v1116 then

                            else
                                return
                            end
                        end
                    end
                end
            else
                v1116 = 59
                v1117 = 132
                if v1031[1]["hipheight"] ~= nil then
                    u1028[2][1]("Nice change. [0x3]")
                end
                if 5 < v1031[1]["HipHeight"] then
                    while true do
                        u1028[2][1]("Unauthorized action [0x3]")
                        if v1117 <= v1116 then

                        else
                            return
                        end
                    end
                end
            end
            return
        end
        local function check_jump_height_tamper()
            local v1485, v1486
            local v1487 = v1031[1]
            if v1487["jumpHeight"] ~= v1487["JumpHeight"] then
                u1028[2][1]("Nice change. [0x1]")
                if v1031[1]["jumpheight"] ~= nil then
                    u1028[2][1]("Nice change. [0x3]")
                    if 10 < v1031[1]["JumpHeight"] then
                        u1028[2][1]("Unauthorized action [0x5]")
                        return
                    else
                        return
                    end
                else
                    if 10 < v1031[1]["JumpHeight"] then
                        u1028[2][1]("Unauthorized action [0x5]")
                        return
                    else
                        return
                    end
                end
            else
                if v1031[1]["jumpheight"] ~= nil then
                    u1028[2][1]("Nice change. [0x3]")
                    if 10 < v1031[1]["JumpHeight"] then
                        u1028[2][1]("Unauthorized action [0x5]")
                        return
                    else
                        return
                    end
                else
                    if 10 < v1031[1]["JumpHeight"] then
                        u1028[2][1]("Unauthorized action [0x5]")
                        return
                    else
                        return
                    end
                end
            end
        end
        local function check_jump_power_tamper()
            local function reset_jump_power()
                v1031[1]["JumpPower"] = 35
            end
            local v624, v625, v626, v627
            while true do
                local v628 = v1031[1]
                if v628["jumpPower"] ~= v628["JumpPower"] then
                    u1028[2][1]("Nice change. [0x1]")
                end
                if v1031[1]["jumppower"] ~= nil then
                    u1028[2][1]("Nice change. [0x3]")
                end
                v626 = 233
                v627 = 102
                if 50 < v1031[1]["JumpPower"] then
                    u1028[2][1]("Unauthorized action [0x4]")
                    if v626 < v627 then

                    else
                        break
                    end
                else
                    break
                end
            end
            u1028[5][1](reset_jump_power)
            return
        end
        local function check_walk_speed_tamper()
            local function reset_walk_speed()
                v1031[1]["WalkSpeed"] = 16
            end
            local v758, v759
            local v762 = v1031[1]
            if v762["walkSpeed"] ~= v762["WalkSpeed"] then
                u1028[2][1]("Nice change. [0x1]")
            end
            if 25 < v1031[1]["WalkSpeed"] then
                while true do
                    u1028[2][1]("Unauthorized action [0x2]")
                    if 253 < 95 then

                    else
                        break
                    end
                end
            end
            if v1031[1]["walkspeed"] ~= nil then
                u1028[2][1]("Nice change. [0x3]")
            end
            u1028[5][1](reset_walk_speed)
            return
        end
        local v1032, v1033, v1034, v1035, v1036, v1037, v1038, v1039, v1040, v1041, v1042, v1043, v1044
        -- de-flattened dispatcher: 59 states (9, 32, 37, 41, 49, 51, 56, 61, 62, 65, 67, 69, 71, 87, 95, 102, 103, 114, 116, 118, 120, 123, 126, 129, 133, 137, 138, 139, 141, 146, 148, 155, 157, 159, 160, 162, 165, 176, 188, 190, 191, 192, 198, 199, 212, 213, 219, 224, 231, 232, 235, 240, 243, 244, 247, 248, 249, 250, 255)
        -- genuine detection loop (not a linear chain); entry state 95
        -- firing order (state -> successor; | = runtime branch):
        --   9->148, 32->118|71, 37->32|9, 41->219, 49->248, 51->199|198, 56->198, 61->235
        --   62->37, 65->102, 67->116, 69->244, 71->160, 87->157, 95->176, 102->250
        --   103->67|41, 114->56, 116->243, 118->137, 120->192, 123->103, 126->67, 129->133|69
        --   133->62, 137->9, 138->255|126, 139->188, 141->129, 146->49|159, 148->65, 155->165|41
        --   157->126, 159->190, 160->9, 162->41|56, 165->232|123, 176->224, 188->114, 190->9|212
        --   191->ret, 192->126, 198->155, 199->141, 212->133|62, 213->247, 219->114|61, 224->231
        --   231->159|138, 232->162, 235->146|212, 240->139|213, 243->240|114, 244->191, 247->114|49, 248->32|212
        --   249->51, 250->249, 255->120|87
        -- loop back-edge(s): 137->9, 160->9, 37->9, 56->198, 146->159; return state(s): 191
        while true do
            if state == 9 then
                state = 148
                v1044 = 194
                v1043 = 138
            elseif state == 32 then
                if v1038 then
                    state = 118
                else
                    state = 71
                end
            elseif state == 37 then
                v1039, v1038 = v1039(v1038)
                v1034 = not v1039
                if v1034 then
                    state = 32
                else
                    state = 9
                end
            elseif state == 41 then
                state = 219
                v1036 = 42
                v1037 = 148
            elseif state == 49 then
                state = 248
                v1034 = u1028[2][1]
                v1035 = v1038
            elseif state == 51 then
                v1032(v1033, v1040)
                v1040 = "JumpPower\0"
                if v1036 <= v1037 then
                    state = 199
                else
                    state = 198
                end
            elseif state == 56 then
                v1040 = "number"
                state = 198
                v1032 = { [3] = 1, [1] = v1031[1] }
                v1032[2] = v1032
                v1033 = { [3] = 1, [1] = "HipHeight" }
                v1033[2] = v1033
            elseif state == 61 then
                v1040 = { [3] = 1, [1] = v1040 }
                state = 235
                v1040[2] = v1040
                v1038 = u1027:signal_connect_wrapper({ u1028[3], v1032, u1028[2], v1033, u1028[4], u1028[1], v1040, u1028[6], u1028[5] })
                v1039 = u1028[5][1]
                v1036 = 224
                v1037 = 243
            elseif state == 62 then
                v1040 = { [3] = 1, [1] = v1040 }
                state = 37
                v1040[2] = v1040
                v1038 = u1027:signal_connect_wrapper({ u1028[3], v1032, u1028[2], v1033, u1028[4], u1028[1], v1040, u1028[6], u1028[5] })
                v1039 = u1028[5][1]
            elseif state == 65 then
                v1033 = v1032(v1033, v1040)
                state = 102
                v1032 = v1033.Connect
                v1040 = check_walk_speed_tamper
            elseif state == 67 then
                v1040 = "number"
                v1032 = { [3] = 1, [1] = v1031[1] }
                v1032[2] = v1032
                state = 116
                v1033 = { [3] = 1, [1] = "JumpPower" }
                v1033[2] = v1033
                v1036 = 13
                v1037 = 93
            elseif state == 69 then
                state = 244
            elseif state == 71 then
                v1034 = u1028[2][1]
                state = 160
                v1035 = "Unknown."
            elseif state == 87 then
                v1034 = u1028[2][1]
                state = 157
                v1035 = "Unknown."
            elseif state == 95 then
                v1033 = "Humanoid"
                v1031 = p1029.WaitForChild
                state = 176
                v1032 = p1029
                v1036 = 130
                v1037 = 75
            elseif state == 102 then
                state = 250
                v1032(v1033, v1040)
            elseif state == 103 then
                v1034(v1035)
                if v1044 < v1043 then
                    state = 67
                else
                    state = 41
                end
            elseif state == 114 then
                state = 56
                v1044 = 254
                v1043 = 125
            elseif state == 116 then
                state = 243
                v1040 = { [3] = 1, [1] = v1040 }
                v1040[2] = v1040
                v1039 = u1028[5][1]
                v1038 = u1027:signal_connect_wrapper({ u1028[3], v1032, u1028[2], v1033, u1028[4], u1028[1], v1040, u1028[6], u1028[5] })
            elseif state == 118 then
                state = 137
                v1034 = u1028[2][1]
                v1035 = v1038
            elseif state == 120 then
                state = 192
                v1034 = u1028[2][1]
                v1035 = v1038
            elseif state == 123 then
                v1034 = u1028[2][1]
                state = 103
                v1035 = "Unknown."
            elseif state == 126 then
                state = 67
            elseif state == 129 then
                v1032(v1033, v1040)
                v1040 = "JumpHeight\0"
                v1033 = v1031[1]
                v1032 = v1031[1].GetPropertyChangedSignal
                if v1044 < v1043 then
                    state = 133
                else
                    state = 69
                end
            elseif state == 133 then
                v1040 = "function"
                v1032 = { [3] = 1, [1] = v1031[1] }
                v1032[2] = v1032
                state = 62
                v1033 = { [3] = 1, [1] = "GetPropertyChangedSignal" }
                v1033[2] = v1033
            elseif state == 137 then
                state = 9
                v1034(v1035)
            elseif state == 138 then
                v1034 = not v1039
                if v1034 then
                    state = 255
                else
                    state = 126
                end
            elseif state == 139 then
                state = 188
                v1034 = u1028[2][1]
                v1035 = v1038
            elseif state == 141 then
                state = 129
                v1033 = v1032(v1033, v1040)
                v1032 = v1033.Connect
                v1040 = check_jump_power_tamper
            elseif state == 146 then
                if v1038 then
                    state = 49
                else
                    state = 159
                end
                v1042 = 27
                v1041 = 102
            elseif state == 148 then
                v1033 = v1031[1]
                v1040 = "WalkSpeed\0"
                state = 65
                v1032 = v1031[1].GetPropertyChangedSignal
                v1036 = 131
                v1037 = 156
            elseif state == 155 then
                v1039, v1038 = v1039(v1038)
                v1034 = not v1039
                if v1034 then
                    state = 165
                else
                    state = 41
                end
            elseif state == 157 then
                state = 126
                v1034(v1035)
            elseif state == 159 then
                state = 190
                v1034 = u1028[2][1]
                v1035 = "Unknown."
            elseif state == 160 then
                state = 9
                v1034(v1035)
            elseif state == 162 then
                v1034(v1035)
                if v1036 <= v1037 then
                    state = 41
                else
                    state = 56
                end
            elseif state == 165 then
                if v1038 then
                    state = 232
                else
                    state = 123
                end
                v1036 = 22
                v1037 = 208
            elseif state == 176 then
                local v1045 = v1031(v1032, v1033)
                state = 224
                v1031 = { [3] = 1, [1] = v1045 }
                v1031[2] = v1031
                v1032 = v1031[1]
                v1033 = "WalkSpeed"
            elseif state == 188 then
                state = 114
                v1034(v1035)
            elseif state == 190 then
                v1034(v1035)
                if v1041 <= v1042 then
                    state = 9
                else
                    state = 212
                end
            elseif state == 191 then
                v1032(v1033, v1040)
                return
            elseif state == 192 then
                state = 126
                v1034(v1035)
            elseif state == 198 then
                v1040 = { [3] = 1, [1] = v1040 }
                state = 155
                v1040[2] = v1040
                v1038 = u1027:signal_connect_wrapper({ u1028[3], v1032, u1028[2], v1033, u1028[4], u1028[1], v1040, u1028[6], u1028[5] })
                v1039 = u1028[5][1]
            elseif state == 199 then
                state = 141
                v1032 = v1031[1].GetPropertyChangedSignal
                v1033 = v1031[1]
            elseif state == 212 then
                if v1043 < v1044 then
                    state = 133
                else
                    state = 62
                end
            elseif state == 213 then
                v1035 = "Unknown."
                state = 247
                v1034 = u1028[2][1]
            elseif state == 219 then
                v1040 = "number"
                v1032 = { [3] = 1, [1] = v1031[1] }
                v1032[2] = v1032
                v1033 = { [3] = 1, [1] = "JumpHeight" }
                v1033[2] = v1033
                if v1037 <= v1036 then
                    state = 114
                else
                    state = 61
                end
                v1044 = 188
                v1043 = 65
            elseif state == 224 then
                v1032 = { [3] = 1, [1] = v1032 }
                v1032[2] = v1032
                state = 231
                v1033 = { [3] = 1, [1] = v1033 }
                v1033[2] = v1033
                v1040 = { [3] = 1, [1] = "number" }
                v1040[2] = v1040
                v1039 = u1028[5][1]
                v1038 = u1027:signal_connect_wrapper({ u1028[3], v1032, u1028[2], v1033, u1028[4], u1028[1], v1040, u1028[6], u1028[5] })
            elseif state == 231 then
                v1039, v1038 = v1039(v1038)
                if v1036 <= v1037 then
                    state = 159
                else
                    state = 138
                end
            elseif state == 232 then
                state = 162
                v1034 = u1028[2][1]
                v1035 = v1038
            elseif state == 235 then
                v1039, v1038 = v1039(v1038)
                v1034 = not v1039
                if v1034 then
                    state = 146
                else
                    state = 212
                end
            elseif state == 240 then
                if v1038 then
                    state = 139
                else
                    state = 213
                end
            elseif state == 243 then
                v1039, v1038 = v1039(v1038)
                v1034 = not v1039
                if v1034 then
                    state = 240
                else
                    state = 114
                end
            elseif state == 244 then
                v1033 = v1032(v1033, v1040)
                state = 191
                v1040 = check_jump_height_tamper
                v1032 = v1033.Connect
            elseif state == 247 then
                v1034(v1035)
                if v1036 < v1037 then
                    state = 114
                else
                    state = 49
                end
            elseif state == 248 then
                v1034(v1035)
                if v1037 < v1036 then
                    state = 32
                else
                    state = 212
                end
            elseif state == 249 then
                state = 51
                v1033 = v1032(v1033, v1040)
                v1032 = v1033.Connect
                v1040 = check_hip_height_tamper
            elseif state == 250 then
                v1032 = v1031[1].GetPropertyChangedSignal
                v1040 = "HipHeight\0"
                state = 249
                v1033 = v1031[1]
            elseif state == 255 then
                if v1038 then
                    state = 120
                else
                    state = 87
                end
            end
        end
    end
end
env.noop_ob = function()

end
env.memo_band_gd = function(p1056, p1057, p1058, p1059)
    -- env.memo_band_gd  (original key: id)
    -- kind: bitop
    -- Memoised bitwise AND over cache gd; MBA-obfuscated formula.
    p1056.memo_cache_gd[p1059] = -2 * p1056.bit_band(p1056.bit_bnot(p1057), p1058) + (p1056.bit_bnot(p1056.bit_bor(p1056.bit_bnot(p1057), p1056.bit_bnot(p1058))) + p1056.bit_bnot(p1057) + p1058 + -2 * p1056.bit_bnot(p1056.bit_bxor(p1057, p1058))) + p1056.bit_bnot(p1056.bit_bxor(p1057, p1058))
    return p1056.memo_cache_gd[p1059]
end
env.signal_connect_wrapper = function(u1060, u1061)
    -- env.signal_connect_wrapper  (original key: Fc)
    -- kind: closure_builder
    -- Wraps signal Connect to monitor subscriptions.
    return function()
        local function read_signal_upper_method()
            local v1108, v1109, v1110
            v1110 = u1061[2][1]
            v1109 = u1061[4][1]
            v1108 = tostring
            v1109 = v1108(v1109)
            v1108 = v1109.upper
            return v1110[v1108(v1109)]
        end
        local function probe_signal_connect()
            u1061[2][1][u1061[4][1]]["Connect"]("Test")
        end
        local function probe_signal_method_call()
            local v776 = nil
            u1061[2][1][u1061[4][1]]()
        end
        local state = 247
        local v1063, v1064, v1065, v1066, v1067, v1068, v1069, v1070, v1071, v1072, v1073, v1074, v1075, v1076, v1077, v1078, v1079, v1080, v1081, v1082, v1083, v1084, v1085, v1086, v1087, v1088, v1089, v1090, v1091, v1092, v1093, v1094, v1095, v1096
        -- de-flattened dispatcher: 62 states (1, 2, 3, 6, 10, 22, 25, 28, 38, 45, 49, 55, 57, 59, 65, 68, 75, 80, 81, 91, 95, 97, 99, 101, 105, 106, 112, 116, 121, 122, 124, 131, 136, 141, 143, 144, 146, 148, 151, 152, 154, 157, 159, 160, 161, 162, 163, 165, 166, 174, 178, 190, 204, 210, 211, 213, 216, 219, 233, 235, 247, 253)
        -- genuine detection loop (not a linear chain); entry state 247
        -- firing order (state -> successor; | = runtime branch):
        --   1->144|211, 2->165|124, 3->97, 6->148, 10->45, 22->141, 25->131, 28->75|211
        --   38->106|143, 45->154|213, 49->91, 55->25|174, 57->2, 59->10|213, 65->55|174, 68->57
        --   75->49|116, 80->146, 81->112|216, 91->247|116, 95->151|253, 97->204, 99->105|213, 101->124|65
        --   105->235, 106->157|81, 112->65|6, 116->152|211, 121->190, 122->1, 124->166|253, 131->174|65
        --   136->81|174, 141->219|210, 143->59, 144->163, 146->122|68, 148->160, 151->162, 152->22|112
        --   154->3|22, 157->136, 159->99, 160->154, 161->28, 162->25|253, 163->211|213, 165->101
        --   166->95, 174->210|106, 178->65|106, 190->3|10, 204->122|10, 210->178, 211->159|105, 213->80|68
        --   216->121|3, 219->233, 233->65|124, 235->38|166, 247->161, 253->ret
        -- loop back-edge(s): 91->247, 178->65, 112->65, 38->106, 45->154, 146->122, 162->25, 101->65, 154->22, 136->174, 131->65; return state(s): 253
        while true do
            if state == 1 then
                v1076, v1077 = v1076(v1077)
                if v1076 then
                    state = 144
                else
                    state = 211
                end
            elseif state == 2 then
                v1064 = v1064(v1065, v1066)
                v1073 = not v1064
                if v1073 then
                    state = 165
                else
                    state = 124
                end
            elseif state == 3 then
                v1082 = u1061[9][1]
                state = 97
                v1068 = probe_signal_method_call
            elseif state == 6 then
                state = 148
                v1080 = 75
                v1081 = 113
            elseif state == 10 then
                v1073 = u1061[3][1]
                state = 45
                v1064 = "Skibidi got " .. v1078
            elseif state == 22 then
                state = 141
                v1078 = u1061[1][1]
                v1077 = u1061[4][1]
                v1067 = "Wrong type: "
                v1076 = u1061[2][1][v1077]
            elseif state == 25 then
                state = 131
                v1082 = u1061[3][1]
                v1068 = "Failed to index metamethod"
            elseif state == 28 then
                v1068 = v1068()
                if v1069 <= v1070 then
                    state = 75
                else
                    state = 211
                end
            elseif state == 38 then
                v1066 = "invalid argument #1 to 'Connect' "
                if v1071 < v1072 then
                    state = 106
                else
                    state = 143
                end
                v1065 = v1064
                v1064 = v1064.find
            elseif state == 45 then
                v1073(v1064)
                if v1074 < v1075 then
                    state = 154
                else
                    state = 213
                end
            elseif state == 49 then
                state = 91
                v1068 = "The great trolling of 2026"
                v1082 = u1061[3][1]
            elseif state == 55 then
                v1068 = v1067["Connect"]
                v1082 = not v1068
                if v1082 then
                    state = 25
                else
                    state = 174
                end
            elseif state == 57 then
                v1065 = v1064(v1065)
                v1064 = v1065.find
                state = 2
                v1066 = "attempt to call a RBXScriptSignal"
            elseif state == 59 then
                v1064 = v1064(v1065, v1066)
                v1073 = not v1064
                if v1073 then
                    state = 10
                else
                    state = 213
                end
            elseif state == 65 then
                v1078 = u1061[2][1]
                v1076 = u1061[4][1]
                v1092 = 111
                v1067 = v1078[v1076]
                if v1092 <= v1063 then
                    state = 55
                else
                    state = 174
                end
                v1074 = 21
                v1093 = 22
                v1075 = 43
            elseif state == 68 then
                state = 57
                v1064 = tostring
                v1065 = v1068
            elseif state == 75 then
                v1082 = not v1068
                if v1082 then
                    state = 49
                else
                    state = 116
                end
                v1085 = 139
                v1083 = 163
                v1084 = 215
            elseif state == 80 then
                v1064 = "Why is you dtc"
                state = 146
                v1073 = u1061[3][1]
            elseif state == 81 then
                v1076 = u1061[4][1]
                v1078 = u1061[2][1]
                v1095 = 129
                v1067 = v1078[v1076]
                if v1083 < v1095 then
                    state = 112
                else
                    state = 216
                end
                v1096 = 154
                v1071 = 83
                v1072 = 49
            elseif state == 91 then
                v1082(v1068)
                if v1079 <= v1070 then
                    state = 247
                else
                    state = 116
                end
            elseif state == 95 then
                v1082 = v1082(v1068)
                if v1082 then
                    state = 151
                else
                    state = 253
                end
            elseif state == 97 then
                v1082, v1068 = v1082(v1068)
                state = 204
                v1067 = u1061[9][1]
                v1078 = probe_signal_connect
            elseif state == 99 then
                v1073(v1064)
                if v1080 < v1081 then
                    state = 105
                else
                    state = 213
                end
            elseif state == 101 then
                v1073(v1064)
                if v1070 <= v1079 then
                    state = 124
                else
                    state = 65
                end
            elseif state == 105 then
                state = 235
                v1064 = tostring
                v1065 = v1078
                v1070 = 102
                v1074 = 179
                v1079 = 137
                v1075 = 87
            elseif state == 106 then
                v1078 = u1061[2][1]
                v1076 = u1061[4][1]
                v1067 = v1078[v1076]
                v1068 = v1067["Wait"]
                v1082 = not v1068
                if v1082 then
                    state = 157
                else
                    state = 81
                end
                v1070 = 190
                v1079 = 147
            elseif state == 112 then
                v1068 = v1067 ~= v1078
                v1067 = "Did not return any value"
                if v1080 < v1081 then
                    state = 65
                else
                    state = 6
                end
            elseif state == 116 then
                v1078 = u1061[2][1]
                v1082 = assert
                v1076 = u1061[4][1]
                v1091 = 198
                if v1063 < v1091 then
                    state = 152
                else
                    state = 211
                end
                v1094 = 52
                v1090 = 125
                v1087 = 21
            elseif state == 121 then
                state = 190
                v1082 = u1061[3][1]
                v1068 = "I have no words for you bro"
            elseif state == 122 then
                state = 1
                v1077 = read_signal_upper_method
                v1095 = 235
            elseif state == 124 then
                v1068 = "function"
                v1082 = u1061[7][1]
                if v1082 == v1068 then
                    state = 166
                else
                    state = 253
                end
            elseif state == 131 then
                v1082(v1068)
                if v1074 < v1075 then
                    state = 174
                else
                    state = 65
                end
            elseif state == 136 then
                v1082(v1068)
                if v1090 < v1091 then
                    state = 81
                else
                    state = 174
                end
            elseif state == 141 then
                v1078 = v1078(v1076)
                v1067 = v1067 .. v1078
                if v1085 <= v1084 then
                    state = 219
                else
                    state = 210
                end
            elseif state == 143 then
                state = 59
            elseif state == 144 then
                state = 163
                v1073 = u1061[3][1]
                v1064 = "W hooks"
            elseif state == 146 then
                v1073(v1064)
                if v1092 < v1093 then
                    state = 122
                else
                    state = 68
                end
            elseif state == 148 then
                state = 160
                v1082(v1068, v1067)
                v1067 = u1061[1][1]
                v1078 = u1061[2][1][v1076]
            elseif state == 151 then
                v1082 = u1061[6][1]
                v1067 = u1061[4][1]
                state = 162
                v1068 = u1061[2][1][v1067]
            elseif state == 152 then
                v1067 = v1078[v1076]
                if v1086 < v1087 then
                    state = 22
                else
                    state = 112
                end
                v1078 = nil
                v1063 = 213
            elseif state == 154 then
                v1078 = u1061[7][1]
                v1068 = v1067 == v1078
                if v1088 <= v1089 then
                    state = 3
                else
                    state = 22
                end
            elseif state == 157 then
                state = 136
                v1082 = u1061[3][1]
                v1068 = "And i said to him, doctor why am i detected?"
            elseif state == 159 then
                v1073 = u1061[3][1]
                state = 99
                v1064 = "Noob"
            elseif state == 160 then
                state = 154
                v1067 = v1067(v1078)
            elseif state == 161 then
                state = 28
                v1068 = u1061[5][1]
                v1070 = 51
            elseif state == 162 then
                v1082(v1068)
                if v1084 < v1085 then
                    state = 25
                else
                    state = 253
                end
            elseif state == 163 then
                v1073(v1064)
                if v1079 < v1070 then
                    state = 211
                else
                    state = 213
                end
            elseif state == 165 then
                state = 101
                v1073 = u1061[3][1]
                v1064 = "W RBXScriptSignal hook"
            elseif state == 166 then
                state = 95
                v1082 = u1061[8][1]
                v1067 = u1061[4][1]
                v1068 = u1061[2][1][v1067]
                v1085 = 17
                v1084 = 125
            elseif state == 174 then
                v1076 = u1061[4][1]
                v1078 = u1061[2][1]
                v1067 = v1078[v1076]
                v1068 = v1067["ConnectParallel"]
                v1082 = not v1068
                if v1082 then
                    state = 210
                else
                    state = 106
                end
                v1074 = 15
                v1075 = 151
            elseif state == 178 then
                v1082(v1068)
                if v1094 <= v1087 then
                    state = 65
                else
                    state = 106
                end
            elseif state == 190 then
                v1082(v1068)
                if v1095 <= v1096 then
                    state = 3
                else
                    state = 10
                end
            elseif state == 204 then
                v1067, v1078 = v1067(v1078)
                v1076 = u1061[9][1]
                if v1074 <= v1075 then
                    state = 122
                else
                    state = 10
                end
            elseif state == 210 then
                state = 178
                v1068 = "Where is ConnectParallel"
                v1082 = u1061[3][1]
            elseif state == 211 then
                if v1067 then
                    state = 159
                else
                    state = 105
                end
            elseif state == 213 then
                if v1082 then
                    state = 80
                else
                    state = 68
                end
            elseif state == 216 then
                v1068 = v1067["Once"]
                v1082 = not v1068
                if v1082 then
                    state = 121
                else
                    state = 3
                end
            elseif state == 219 then
                state = 233
            elseif state == 233 then
                v1082(v1068, v1067)
                v1082 = u1061[7][1]
                v1068 = "RBXScriptSignal"
                if v1082 == v1068 then
                    state = 65
                else
                    state = 124
                end
            elseif state == 235 then
                v1064 = v1064(v1065)
                if v1074 < v1095 then
                    state = 38
                else
                    state = 166
                end
            elseif state == 247 then
                state = 161
                v1069 = 30
                v1089 = 81
                v1086 = 78
                v1088 = 226
                v1063 = 38
                v1079 = 80
                v1080 = 212
                v1081 = 128
            elseif state == 253 then
                return
            end
        end
    end
end
env.memo_string_xor_yd = function(p1099, p1100, p1101, p1102)
    -- env.memo_string_xor_yd  (original key: Bd)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Oc over cache yd.
    p1099.memo_cache_yd[p1102] = p1099.make_xor_decoder_alt(p1100, p1101)
    return p1099.memo_cache_yd[p1102]
end
env.get_parent_property = function(u1103, u1104)
    -- env.get_parent_property  (original key: pb)
    -- kind: closure_builder
    -- Reads the Parent property of a bundled instance.
    -- u1104[1][1] ~ Roblox Instance (used via parent)
    return function()
        return u1104[1][1]["parent"]
    end
end
env.lookup_uppercased_key = function(u1105, u1106)
    -- env.lookup_uppercased_key  (original key: Kc)
    -- kind: wrapper
    -- Looks up a table key after uppercasing the input string.
    return function()
        local v1108, v1109, v1110
        v1110 = u1106[1][1]
        v1109 = u1106[2][1]
        v1108 = tostring
        v1109 = v1108(v1109)
        v1108 = v1109.upper
        return v1110[v1108(v1109)]
    end
end
env.hipheight_change_check = function(u1111, u1112)
    -- env.hipheight_change_check  (original key: ba)
    -- kind: closure_builder
    -- Checks HipHeight against expected bounds.
    -- u1112[1][1] ~ Roblox Humanoid (used via HipHeight, hipheight)
    return function()
        local v1114, v1115, v1116, v1117
        local v1118 = u1112[1][1]
        v1116 = 224
        v1117 = 219
        if v1118["hipHeight"] ~= v1118["HipHeight"] then
            u1112[2][1]("Nice change. [0x1]")
            if v1116 < v1117 then

            else
                v1116 = 59
                v1117 = 132
                if u1112[1][1]["hipheight"] ~= nil then
                    u1112[2][1]("Nice change. [0x3]")
                end
                if 5 < u1112[1][1]["HipHeight"] then
                    while true do
                        u1112[2][1]("Unauthorized action [0x3]")
                        if v1117 <= v1116 then

                        else
                            return
                        end
                    end
                end
            end
        else
            v1116 = 59
            v1117 = 132
            if u1112[1][1]["hipheight"] ~= nil then
                u1112[2][1]("Nice change. [0x3]")
            end
            if 5 < u1112[1][1]["HipHeight"] then
                while true do
                    u1112[2][1]("Unauthorized action [0x3]")
                    if v1117 <= v1116 then

                    else
                        return
                    end
                end
            end
        end
        return
    end
end
env.set_jumppower_35 = function(u1119, u1120)
    -- env.set_jumppower_35  (original key: fa)
    -- kind: closure_builder
    -- Sets a humanoid JumpPower property (value 35) as an integrity probe.
    -- u1120[1][1] ~ Roblox Humanoid (used via JumpPower)
    return function()
        u1120[1][1]["JumpPower"] = 35
    end
end
env.security_string_check = function(u1121, u1122)
    -- env.security_string_check  (original key: ib)
    -- kind: closure_builder
    -- Checks security-related string values for tampering.
    return function(p1123, p1124, ...)
        local v1126, v1127, v1128, v1129, v1130, v1131, v1132, v1133
        while true do
            p1123 = { [3] = 1, [1] = p1123 }
            p1123[2] = p1123
            p1124 = { [3] = 1, [1] = p1124 }
            p1124[2] = p1124
            v1133 = {}
            v1132 = u1121.box_values(...)
            u1121.store_varargs(v1133, 1, u1121.unbox_values(v1132))
            v1131 = { [3] = 1, [1] = v1133 }
            v1131[2] = v1131
            v1133 = xpcall
            v1132 = u1121:invoke_indexed_with_args({ p1123, v1131, p1124 })
            v1126 = u1121.noop_ob
            v1128 = 219
            v1129 = 142
            v1133, v1132 = v1133(v1132, v1126)
            v1126 = tostring
            v1127 = v1132
            v1126 = v1126(v1127)
            local __exit2 = 0
            while true do
                v1127 = v1126
                v1126 = v1126.lower
                v1127 = v1126(v1127)
                v1126 = v1127.find
                v1130 = "blocked"
                v1126 = v1126(v1127, v1130)
                if v1126 then
                    __exit2 = 2
                    break
                else
                    v1126 = tostring
                    v1127 = v1132
                    v1127 = v1126(v1127)
                    v1126 = v1127.lower
                    v1127 = v1126(v1127)
                    v1130 = "security"
                    v1126 = v1127.find
                    if v1128 <= v1129 then

                    else
                        __exit2 = 1
                        break
                    end
                end
            end
            if __exit2 == 1 then
                v1126 = v1126(v1127, v1130)
                v1128 = 40
                v1129 = 213
                if v1126 then
                    u1122[1][1]("Blocked function. [0x1]")
                    if v1128 < v1129 then
                        return
                    end
                else
                    return
                end
            else
                v1128 = 40
                v1129 = 213
                if v1126 then
                    u1122[1][1]("Blocked function. [0x1]")
                    if v1128 < v1129 then
                        return
                    end
                else
                    return
                end
            end
        end
    end
end
env.memo_add_xorkey_md = function(p1134, p1135, p1136, p1137)
    -- env.memo_add_xorkey_md  (original key: nd)
    -- kind: bitop
    -- Memoised add(bxor(x,13787),y) over cache md; MBA-obfuscated.
    p1134.memo_cache_md[p1137] = p1136 + p1134.bit_bxor(13787, p1135)
    return p1134.memo_cache_md[p1137]
end
env.generic_iterator = (function()
    local l_type = type
    local l_getmetatable = getmetatable
    local l_pairs = pairs
    return function(p1138, p1139, p1140)
        if l_type(p1138) ~= "function" then
            local v1141 = l_getmetatable(p1138)
            if v1141 ~= nil and v1141.__iter ~= nil then
                return v1141.__iter(p1138)
            end
            if v1141 then
                v1141 = v1141.__call
            end
            if v1141 == nil and l_type(p1138) == "table" then
                return l_pairs(p1138)
            end
        end
        return p1138, p1139, p1140
    end
end)()
env.terrain_change_monitor = function(u1142, u1143)
    -- env.terrain_change_monitor  (original key: u)
    -- kind: closure_builder
    -- Monitors terrain for unexpected changes.
    return function()
        local v1145, v1146, v1147, v1150, v1151, v1152, v1153
        v1152 = { [3] = 1, [1] = u1143[5][1] }
        v1152[2] = v1152
        v1145 = { [3] = 1, [1] = "Changed" }
        v1145[2] = v1145
        v1146 = { [3] = 1, [1] = "RBXScriptSignal" }
        v1146[2] = v1146
        while true do
            v1147 = u1143[3][1]
            v1153 = u1142:signal_connect_wrapper({ u1143[2], v1152, u1143[4], v1145, u1143[1], u1143[7], v1146, u1143[6], u1143[3] })
            v1147, v1153 = v1147(v1153)
            if not v1147 then
                if v1153 then
                    u1143[4][1](v1153)
                else
                    u1143[4][1]("Unknown.")
                end
            end
            v1146 = u1143[5][1]
            v1147 = "Terrain"
            v1145 = v1146.WaitForChild
            v1145 = v1145(v1146, v1147)
            v1152 = v1145["Changed"]
            v1146 = u1142:xray_detection({ u1143[4] })
            if 95 <= 237 then
                break
            end
        end
        v1145 = v1152
        v1152 = v1152.Connect
        v1152(v1145, v1146)
        return
    end
end
env.bait_call_southpark = function(u1157, u1158)
    -- env.bait_call_southpark  (original key: Gb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u1158[1][1]("DoYouKnowHowToStartAFireSouthPark")
    end
end
env.main_ac_actor_detection = function(u1162, u1163)
    -- env.main_ac_actor_detection  (original key: Dc)
    -- kind: closure_builder
    -- Detects the main anticheat actor/thread context.
    return function()
        local function report_undetected_bait()
            u1163[9][1]("Hello why is my anticheat undetected? [0x67]")
        end
        local function report_no_destroy()
            u1163[9][1]("no destroy pls.. [-0x38F1A4]")
        end
        local v1164 = 57
        local v1165, v1166, v1167, v1168, v1169, v1170, v1171, v1172, v1173, v1174, v1175, v1176, v1177, v1178
        while true do
            local v1179
            if v1164 < 107 then
                if v1164 > 47 then
                    if v1164 > 68 then
                        if v1164 < 84 then
                            v1173 = "LocalScript"
                            v1164 = 4425 / v1164
                            v1179 = v1165
                        elseif v1164 > 84 then
                            v1164 = 318 - v1164
                            v1166 = v1166(v1167, v1165)
                            v1179 = u1163[5][1]
                            v1167 = v1179["new"]
                            v1165 = v1174
                        else
                            v1168(v1169)
                            v1164 = v1170 <= v1171 and v1164 + 117 or 13440 / v1164
                            v1179 = v1165
                            v1165 = v1174
                        end
                    elseif v1164 < 59 then
                        if v1164 > 49 then
                            v1164 = 99
                            v1166 = u1163[5][1]["new"]
                            v1179 = u1163[3][1]
                            v1167 = "LocalScript"
                            v1165 = v1174
                        else
                            v1168 = u1163[9][1]
                            v1164 = 84
                            v1169 = "Unknown."
                            v1179 = v1165
                            v1165 = v1174
                        end
                    elseif v1164 <= 59 then
                        v1164 = 193 - v1164
                        v1172 = v1172(v1173, v1174)
                        v1173 = u1163[4][1]
                        v1179 = v1165
                        v1165 = v1174
                    else
                        v1177 = "RBXScriptSignal"
                        v1173 = { [3] = 1, [1] = v1167 }
                        v1173[2] = v1173
                        local v1181 = { [3] = 1, [1] = "Destroying" }
                        v1164 = 242
                        v1181[2] = v1181
                        v1179 = v1165
                        v1165 = v1181
                        v1170 = 234
                        v1171 = 100
                    end
                elseif v1164 < 30 then
                    if v1164 >= 17 then
                        if v1164 > 17 then
                            v1164 = v1164 + 137
                            v1168 = u1163[9][1]
                            v1169 = v1175
                            v1179 = v1165
                            v1165 = v1174
                        else
                            v1164 = v1175 and v1164 + 162 or 833 / v1164
                            v1179 = v1165
                            v1165 = v1174
                        end
                    elseif v1164 <= 2 then
                        v1164 = 237
                        v1176 = u1163[5][1]["new"]
                        v1172 = "LocalScript"
                        v1173 = v1165
                        v1165 = v1174
                        v1179 = v1173
                        local v1182 = v1173
                        v1173 = v1179
                        v1182 = v1179
                        v1179 = v1173
                    else
                        v1164 = 16 - v1164
                        v1179 = v1165(v1176)
                        v1165 = v1174
                    end
                elseif v1164 > 38 then
                    if v1164 <= 39 then
                        v1164 = 157
                        v1168(v1169)
                        v1179 = v1165
                        v1165 = v1174
                    else
                        v1175 = u1162:signal_connect_wrapper({ u1163[10], v1173, u1163[9], v1174, u1163[8], u1163[6], v1177, u1163[7], u1163[1] })
                        v1164 = 6110 / v1164
                        v1178 = u1163[1][1]
                        v1179 = v1165
                        v1165 = v1174
                    end
                elseif v1164 < 33 then
                    local v1183 = v1166["Destroying"]
                    v1164 = 168 - v1164
                    v1177 = report_no_destroy
                    v1173 = v1183.Connect
                    v1179 = v1165
                    v1165 = v1183
                elseif v1164 <= 33 then
                    v1173 = { [3] = 1, [1] = v1166 }
                    v1173[2] = v1173
                    local v1186 = { [3] = 1, [1] = "Destroying" }
                    v1164 = 80 - v1164
                    v1186[2] = v1186
                    v1177 = { [3] = 1, [1] = "RBXScriptSignal" }
                    v1177[2] = v1177
                    v1179 = v1165
                    v1165 = v1186
                else
                    v1164 = v1175 and 1102 / v1164 or 228
                    v1179 = v1165
                    v1165 = v1174
                end
            elseif v1164 <= 179 then
                if v1164 <= 157 then
                    if v1164 < 134 then
                        if v1164 > 107 then
                            v1178, v1175 = v1178(v1175)
                            v1168 = not v1178
                            v1164 = v1168 and 17 or 290 - v1164
                            v1179 = v1165
                            v1165 = v1174
                        else
                            v1164 = 160
                            v1168(v1169)
                            v1179 = v1165
                            v1165 = v1174
                        end
                    elseif v1164 <= 138 then
                        if v1164 > 134 then
                            v1173(v1174, v1177)
                            v1164 = 201
                            v1173 = v1167["Destroying"]
                            v1177 = report_undetected_bait
                            v1179 = v1165
                            v1165 = v1174
                        else
                            local v1187 = v1173()
                            local v1188 = "Name"
                            v1164 = 331 - v1164
                            v1172[v1188] = v1187
                            v1173 = "main_ac"
                            v1179 = v1165
                            v1165 = v1174
                        end
                    else
                        v1164 = 4710 / v1164
                        v1179 = v1165
                        v1165 = v1174
                    end
                elseif v1164 < 166 then
                    if v1164 > 160 then
                        v1173(v1174, v1177)
                        return
                    end
                    v1164 = v1164 + -92
                    v1179 = v1165
                    v1165 = v1174
                elseif v1164 <= 166 then
                    v1168(v1169)
                    v1164 = v1170 < v1171 and 204 - v1164 or 323 - v1164
                    v1179 = v1165
                    v1165 = v1174
                else
                    v1164 = 286 - v1164
                    v1168 = u1163[9][1]
                    v1169 = v1175
                    v1179 = v1165
                    v1165 = v1174
                end
            elseif v1164 > 232 then
                if v1164 > 242 then
                    v1167 = v1167(v1165, v1176)
                    v1164 = 14
                    v1179 = u1163[5][1]["new"]
                    v1176 = "Actor"
                    v1165 = v1174
                elseif v1164 > 237 then
                    v1164 = 56144 / v1164
                    v1177 = { [3] = 1, [1] = v1177 }
                    v1177[2] = v1177
                    v1175 = u1162:signal_connect_wrapper({ u1163[10], v1173, u1163[9], v1174, u1163[8], u1163[6], v1177, u1163[7], u1163[1] })
                    v1178 = u1163[1][1]
                    v1179 = v1165
                    v1165 = v1174
                else
                    v1176 = v1176(v1172, v1173)
                    v1173 = u1163[5][1]
                    v1164 = 75
                    v1172 = v1173["new"]
                    v1179 = v1165
                    v1165 = v1174
                end
            elseif v1164 <= 219 then
                if v1164 > 201 then
                    v1164 = 251
                    v1176 = u1163[2][1]
                    v1179 = "RemoteEvent"
                    v1165 = v1174
                elseif v1164 > 197 then
                    v1164 = 163
                    v1179 = v1165
                    v1165 = v1173
                    v1173 = v1173.Connect
                else
                    v1176["Name"] = v1173
                    v1165["Name"] = "Actor"
                    v1164 = 33
                    v1167["Name"] = "HandshakeEvent"
                    v1173 = "alt-ac-2023"
                    v1166["Name"] = v1173
                    v1179 = v1165
                    v1165 = v1174
                    v1170 = 177
                    v1171 = 134
                end
            elseif v1164 > 228 then
                v1178, v1175 = v1178(v1175)
                v1168 = not v1178
                v1164 = v1168 and v1164 + -194 or 157
                v1179 = v1165
                v1165 = v1174
            else
                v1169 = "Unknown."
                v1164 = 8892 / v1164
                v1168 = u1163[9][1]
                v1179 = v1165
                v1165 = v1174
            end
            v1174 = v1165
            v1165 = v1179
        end
    end
end
env.bait_call_test = function(u1192, u1193)
    -- env.bait_call_test  (original key: Eb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u1193[1][1]("Test")
    end
end
env.http_get_consistency_check = function(u1197, u1198)
    -- env.http_get_consistency_check  (original key: lb)
    -- kind: closure_builder
    -- Checks HttpGet response consistency.
    return function(...)
        local v1200, v1201, v1202, v1203, v1204, v1205
        v1204 = u1197:call_http_get_method({ u1198[3] })
        v1203 = u1198[1][1]
        v1203, v1204 = v1203(v1204)
        v1205 = u1197:http_get_bait_url({ u1198[3] })
        v1202 = u1198[1][1]
        v1202, v1205 = v1202(v1205)
        if v1203 then
            u1198[2][1]("No larping!")
            if v1202 then
                u1198[2][1]("Nice larp.")
                if v1204 ~= v1205 then
                    u1198[2][1]("LARP")
                    return
                else
                    return
                end
            else
                if v1204 ~= v1205 then
                    u1198[2][1]("LARP")
                    return
                else
                    return
                end
            end
        else
            if v1202 then
                u1198[2][1]("Nice larp.")
                if v1204 ~= v1205 then
                    u1198[2][1]("LARP")
                    return
                else
                    return
                end
            else
                if v1204 ~= v1205 then
                    u1198[2][1]("LARP")
                    return
                else
                    return
                end
            end
        end
    end
end
env.spawn_bait_calls = function(u1206, u1207)
    -- env.spawn_bait_calls  (original key: yb)
    -- kind: closure_builder
    -- Spawns threads issuing bait calls.
    -- u1207[5][1] ~ task (used via spawn)
    return function()
        local v1209, v1210
        local v1216 = u1207[5][1]
        v1210 = u1206:http_request_internal({ u1207[3], u1207[2] })
        v1216["spawn"](v1210)
        v1209 = u1207[5][1]["spawn"]
        v1210 = u1206:bait_call_test({ u1207[4] })
        v1209(v1210)
        local v1217 = u1207[5][1]
        v1210 = u1206:bait_call_tsundere_femboy({ u1207[1] })
        v1217["spawn"](v1210)
        v1210 = u1207[5][1]
        v1209 = v1210["spawn"]
        v1210 = u1206:bait_call_tsundere({ u1207[10] })
        v1209(v1210)
        local v1213 = u1207[5][1]
        v1210 = u1206:bait_call_southpark({ u1207[9] })
        v1213["spawn"](v1210)
        v1210 = u1207[5][1]
        if 133 <= 104 then
            local v1214 = u1207[5][1]
            v1210 = u1206:bait_call_southlarp({ u1207[7] })
            v1214["spawn"](v1210)
            return
        else
            local v1215 = u1206:bait_call_no({ u1207[8] })
            v1210["spawn"](v1215)
            v1209 = u1207[5][1]["spawn"]
            v1210 = u1206:bait_call_zb({ u1207[6] })
            v1209(v1210)
            local v1214 = u1207[5][1]
            v1210 = u1206:bait_call_southlarp({ u1207[7] })
            v1214["spawn"](v1210)
            return
        end
    end
end
env.bit_bor = bit32.bor
env.set_flag_true_wb = function(p1218, u1219)
    -- env.set_flag_true_wb  (original key: wb)
    -- kind: closure_builder
    -- Sets a boolean flag field to true.
    return function()
        u1219[1][1] = true
    end
end
env.memo_bxor_const_md = function(p1220, p1221, p1222)
    -- env.memo_bxor_const_md  (original key: pd)
    -- kind: bitop
    -- Memoised bxor(x,55763) over cache md; constant-key XOR.
    p1220.memo_cache_md[p1222] = p1220.bit_bxor(p1221, 55763)
    return p1220.memo_cache_md[p1222]
end
env.noop_la = function()

end
env.bait_call_larp1 = function(u1224, u1225)
    -- env.bait_call_larp1  (original key: v)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u1225[1][1]("larp #1")
    end
end
env.kick_call_error_bait = function(u1229, u1230)
    -- env.kick_call_error_bait  (original key: ec)
    -- kind: closure_builder
    -- Builder that raises an error/kick as a bait response.
    return function()
        local v1233 = u1230[1][1]
        v1233.Kick(v1233, true + "hi")
    end
end
env.memo_store_yd = function(p1236, p1237, p1238)
    -- env.memo_store_yd  (original key: zd)
    -- kind: wrapper
    -- Stores a computed value into cache yd under an id key (memo write helper).
    p1236.memo_cache_yd[p1238] = p1237
    return p1236.memo_cache_yd[p1238]
end
env.trip_invalid_compare = function()
    -- env.trip_invalid_compare  (original key: Wb)
    -- kind: wrapper
    -- Tripwire: performs an intentionally invalid comparison.
    return {} > 5
end
env.asset_blacklist_check = function(u1240, u1241)
    -- env.asset_blacklist_check  (original key: S)
    -- kind: closure_builder
    -- Checks an asset id against a blacklist.
    -- u1241[1][1] ~ table (used via insert)
    return function()
        local v1243, v1244, v1245, v1246, v1247, v1248, v1249
        v1247 = u1241[1][1]["insert"]
        v1244 = u1241[2][1]
        v1248 = "SlopGamingChair"
        v1243 = u1241[3][1]
        v1245 = 97
        v1246 = 130
        v1244 = v1244(v1248)
        v1247(v1243, v1244)
        v1243 = {}
        v1244 = true
        v1243["rbxassetid://5034718129"] = v1244
        v1243["rbxassetid://5642310344"] = v1244
        v1243["rbxassetid://5642383285"] = v1244
        v1243["rbxassetid://5034718180"] = v1244
        local v1256 = "rbxassetid://5054663650"
        v1243[v1256] = v1244
        v1243["rbxassetid://5034768003"] = v1244
        v1243["rbxassetid://1427967925"] = v1244
        v1243["rbxassetid://5060023708"] = v1244
        v1243["rbxassetid://5448127505"] = v1244
        local v1261 = "rbxassetid://6234266378"
        v1243[v1261] = v1244
        v1243["rbxassetid://6401617475"] = v1244
        v1243["rbxassetid://6425281788"] = v1244
        v1243["rbxassetid://1281023007"] = v1244
        v1243["rbxassetid://1072518406"] = v1244
        v1243["rbxassetid://1072518502"] = v1244
        v1243["rbxassetid://2764171053"] = v1244
        v1243["rbxassetid://6578871732"] = v1244
        v1243["rbxassetid://6578933307"] = v1244
        v1243["rbxassetid://6579106223"] = v1244
        if v1245 <= v1246 then
            local v1260 = "rbxassetid://1204397029"
            v1243[v1260] = v1244
            v1243["rbxassetid://4702850565"] = v1244
            v1243["rbxassetid://5587865193"] = v1244
            v1243["rbxassetid://11702779517"] = v1244
            v1243["rbxassetid://13363121645"] = v1244
            v1243["rbxassetid://137842439297855"] = v1244
            v1243["rbxassetid://1352543873"] = v1244
            v1245 = 240
            v1246 = 213
            v1243["rbxassetid://6065821596"] = v1244
            v1243["rbxassetid://6065775281"] = v1244
            v1247 = { [3] = 1, [1] = v1243 }
            v1247[2] = v1247
            v1248 = "avatar"
            v1249 = "configs"
            v1244 = {}
            if v1245 < v1246 then
                local v1258 = { [3] = 1, [1] = v1244 }
                v1258[2] = v1258
                local v1259 = { [3] = 1, [1] = u1240:parse_rbxasset_id({ u1241[1], v1258 }) }
                v1259[2] = v1259
                return
            else
                v1244[5] = "sky"
                v1244[3] = "fonts"
                v1244[8] = "LuaPackages"
                v1244[1] = v1248
                v1244[2] = v1249
                v1244[6] = "sounds"
                v1244[4] = "models"
                v1244[7] = "textures"
                local v1258 = { [3] = 1, [1] = v1244 }
                v1258[2] = v1258
                local v1259 = { [3] = 1, [1] = u1240:parse_rbxasset_id({ u1241[1], v1258 }) }
                v1259[2] = v1259
                return
            end
        else
            v1244[5] = "sky"
            v1244[3] = "fonts"
            v1244[8] = "LuaPackages"
            v1244[1] = v1248
            v1244[2] = v1249
            v1244[6] = "sounds"
            v1244[4] = "models"
            v1244[7] = "textures"
            local v1258 = { [3] = 1, [1] = v1244 }
            v1258[2] = v1258
            local v1259 = { [3] = 1, [1] = u1240:parse_rbxasset_id({ u1241[1], v1258 }) }
            v1259[2] = v1259
            return
        end
    end
end
env.rbxsignal_hook_check = function(u1262, u1263)
    -- env.rbxsignal_hook_check  (original key: W)
    -- kind: closure_builder
    -- Detects hooking of RBXScriptSignal connections.
    return function()
        local v1265, v1266
        if not u1263[1][1] then
            u1263[2][1]("RBXScriptSignal hook. [0x192]")
            return
        else
            return
        end
    end
end
env.get_game_marker = function(u1267, u1268)
    -- env.get_game_marker  (original key: Q)
    -- kind: closure_builder
    -- Reads a marker field from the game object.
    return function()
        return u1268[1][1]["____"]
    end
end
env.random_char_pick = function()
    -- env.random_char_pick  (original key: l)
    -- kind: closure_builder
    -- Picks a random character from a set.
    local state = 128
    local v1271, v1272, v1273, v1274, v1275, v1276, v1277, v1278, v1279
    -- de-flattened dispatcher: 16 states (34, 71, 74, 91, 113, 128, 134, 144, 146, 150, 162, 181, 184, 185, 188, 203)
    -- genuine detection loop (not a linear chain); entry state 128
    -- firing order (state -> successor; | = runtime branch):
    --   34->71, 71->181|128, 74->150|91, 91->146|185, 113->144|203, 128->144|74, 134->113|203, 144->ret
    --   146->144|184, 150->144|91, 162->34, 181->188|134, 184->162, 185->146|184, 188->144|134, 203->144|184
    -- loop back-edge(s): 203->184, 71->128; return state(s): 144
    while true do
        if state == 34 then
            state = 71
            v1277 = v1275
        elseif state == 71 then
            v1276 = v1276(v1277)
            v1273 = v1273 .. v1276
            if v1278 <= v1279 then
                state = 181
            else
                state = 128
            end
        elseif state == 74 then
            if v1274 > 0 then
                state = 150
            else
                state = 91
            end
        elseif state == 91 then
            if v1274 ~= v1274 then
                state = 146
            else
                state = 185
            end
        elseif state == 113 then
            if v1271 < v1272 then
                state = 144
            else
                state = 203
            end
        elseif state == 128 then
            v1271 = 1
            v1272 = 8
            if v1272 ~= v1272 then
                state = 144
            else
                state = 74
            end
            v1274 = 1
            v1278 = 235
            v1279 = 248
            v1273 = ""
        elseif state == 134 then
            if v1274 <= 0 then
                state = 113
            else
                state = 203
            end
        elseif state == 144 then
            return v1273
        elseif state == 146 then
            if v1271 < v1272 then
                state = 144
            else
                state = 184
            end
        elseif state == 150 then
            if v1272 < v1271 then
                state = 144
            else
                state = 91
            end
        elseif state == 162 then
            v1275 = v1275(v1276, v1277)
            v1277 = utf8
            state = 34
            v1276 = v1277["char"]
        elseif state == 181 then
            v1271 = v1271 + v1274
            if v1274 > 0 then
                state = 188
            else
                state = 134
            end
        elseif state == 184 then
            v1275 = math["random"]
            state = 162
            v1276 = 19000
            v1277 = 99999
        elseif state == 185 then
            if v1274 <= 0 then
                state = 146
            else
                state = 184
            end
        elseif state == 188 then
            if v1272 < v1271 then
                state = 144
            else
                state = 134
            end
        elseif state == 203 then
            if v1274 ~= v1274 then
                state = 144
            else
                state = 184
            end
        end
    end
end
env.make_xor_decoder = function(p1280)
    -- env.make_xor_decoder  (original key: Qc)
    -- kind: closure_builder
    -- Factory returning a per-byte XOR string decoder closure.
    local v1282 = nil
    local l_string = string
    local byte = l_string.byte
    v1282 = bit32.bxor
    local function xor_decode_string(p478, p479)
        local v482, v483, v484, v485, v487, v488, v489, v490
        v489 = 1
        v488 = #p478
        v487 = ""
        for v485 = 0, v488 - v489, 1 do
            v490 = byte
            v488 = l_string.char
            v489 = v1282
            v483 = v485 + 1
            v482 = p478
            v490 = v490(v482, v483)
            v482 = byte
            v484 = #p479 - v485 % #p479
            v483 = p479
            v482 = p1280.box_values(v482(v483, v484))
            v489 = p1280.box_values(v489(v490, p1280.unbox_values(v482)))
            v488 = v488(p1280.unbox_values(v489))
            v487 = v487 .. v488
        end
        return v487
    end
    return xor_decode_string
end
env.kick_call_mixedcase_noself = function(u1286, u1287)
    -- env.kick_call_mixedcase_noself  (original key: gc)
    -- kind: closure_builder
    -- Builder that issues a kick with mixed-case message, no self argument.
    return function()
        local v1289 = nil
        v1289 = u1287[1][1]["KICk"]
        return v1289()
    end
end
env.memo_cache_gd = {}
env.memo_string_xor_md = function(p1291, p1292, p1293, p1294)
    -- env.memo_string_xor_md  (original key: od)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Qc over cache md.
    p1291.memo_cache_md[p1294] = p1291.make_xor_decoder(p1292, p1293)
    return p1291.memo_cache_md[p1294]
end
env.memo_add_kd = function(p1295, p1296, p1297, p1298)
    -- env.memo_add_kd  (original key: Od)
    -- kind: bitop
    -- Memoised addition over cache Kd; MBA-obfuscated formula.
    p1295.memo_cache_kd[p1298] = -6 * p1295.bit_bnot(p1297) + (-p1296 + -2 * p1295.bit_bor(p1295.bit_bnot(p1296), p1297) + 5 * p1295.bit_bxor(p1295.bit_band(p1296, p1297), p1295.bit_bnot(p1297))) + 3 * p1295.bit_bor(p1295.bit_bnot(p1297), p1295.bit_bxor(p1296, p1297))
    return p1295.memo_cache_kd[p1298]
end
env.xor_string_decode_builder_alt = function(u1299, u1300)
    -- env.xor_string_decode_builder_alt  (original key: Pc)
    -- kind: closure_builder
    -- Alternate per-byte XOR string decoder builder (bundle: char,byte,bxor).
    return function(p1301, p1302)
        local v1304, v1306, v1307, v1308, v1310, v1311, v1312, v1313
        v1306 = #p1301
        v1307 = 1
        v1308 = ""
        for v1304 = 0, v1306 - 1, 1 do
            v1306 = u1300[1][1]
            v1310 = u1300[2][1]
            v1307 = u1300[3][1]
            v1312 = v1304 + 1
            v1311 = p1301
            v1310 = v1310(v1311, v1312)
            v1311 = u1300[2][1]
            v1313 = v1304 % #p1302
            v1312 = p1302
            v1313 = v1313 + 1
            v1311 = u1299.box_values(v1311(v1312, v1313))
            v1307 = u1299.box_values(v1307(v1310, u1299.unbox_values(v1311)))
            v1306 = v1306(u1299.unbox_values(v1307))
            v1308 = v1308 .. v1306
        end
        return v1308
    end
end
env.vehicle_ancestor_check = function(u1314, u1315)
    -- env.vehicle_ancestor_check  (original key: D)
    -- kind: closure_builder
    -- Checks vehicle/seat ancestry for anomalies.
    return function(p1316)
        local v1318, v1319, v1320, v1321, v1322
        v1321 = u1315[1][1]
        v1320 = v1321[p1316]
        if v1320 then
            v1318 = 165
            v1319 = 4
            if v1320 then
                return true
            else
                v1322 = "Jeep"
                v1320 = p1316.FindFirstAncestor
                v1321 = p1316
                v1320 = v1320(v1321, v1322)
                if v1320 then
                    if v1320 then
                        return true
                    else
                        return false
                    end
                else
                    v1320 = p1316["Parent"]
                    if v1320 then
                        if p1316["Parent"]["Name"] == "Chassis" then
                            return true
                        else
                            return false
                        end
                    else
                        if v1320 then
                            return true
                        else
                            return false
                        end
                    end
                end
            end
        else
            v1322 = p1316["Parent"]
            v1321 = u1315[1][1]
            v1320 = v1321[v1322]
            if 165 <= 4 then
                v1320 = p1316["Parent"]
                if v1320 then
                    if p1316["Parent"]["Name"] == "Chassis" then
                        return true
                    else
                        return false
                    end
                else
                    if v1320 then
                        return true
                    else
                        return false
                    end
                end
            else
                if v1320 then
                    return true
                else
                    v1322 = "Jeep"
                    v1320 = p1316.FindFirstAncestor
                    v1321 = p1316
                    v1320 = v1320(v1321, v1322)
                    if v1320 then
                        if v1320 then
                            return true
                        else
                            return false
                        end
                    else
                        v1320 = p1316["Parent"]
                        if v1320 then
                            if p1316["Parent"]["Name"] == "Chassis" then
                                return true
                            else
                                return false
                            end
                        else
                            if v1320 then
                                return true
                            else
                                return false
                            end
                        end
                    end
                end
            end
        end
    end
end
env.larp_check_setup = function(u1324, u1325)
    -- env.larp_check_setup  (original key: hb)
    -- kind: closure_builder
    -- Sets up a larp/bait check state.
    return function(...)
        local v1327, v1328, v1329, v1330, v1331
        v1329 = { [3] = 1, [1] = false }
        v1329[2] = v1329
        v1330 = u1325[5][1]
        v1328 = u1324:numeric_loop_probe({ u1325[3], u1325[2], u1325[4], v1329 })
        v1327 = {}
        v1331 = {}
        v1327["__index"] = v1328
        v1328 = u1324:hookfunction_table_check({ u1325[3], u1325[2], u1325[4], v1329 })
        v1327["__newindex"] = v1328
        v1330 = v1330(v1331, v1327)
        v1331 = v1330["poke"]
        v1327 = true
        v1330["poke"] = v1327
        if v1329[1] then
            u1325[1][1]("bro dtc dtc lol dtc")
            return v1329[1]
        else
            return v1329[1]
        end
    end
end
env.kick_call_mixedcase = function(u1332, u1333)
    -- env.kick_call_mixedcase  (original key: hc)
    -- kind: closure_builder
    -- Builder that issues a player kick with a mixed-case message.
    return function()
        local v1336 = u1333[1][1]
        return v1336.KICk(v1336)
    end
end
env.scriptcontext_signal_check = function(u1338, u1339)
    -- env.scriptcontext_signal_check  (original key: q)
    -- kind: closure_builder
    -- Checks ScriptContext signals/errors for anomalous activity.
    -- u1339[9][1] ~ task (used via wait)
    -- u1339[5][1] ~ table (used via insert)
    return function()
        local state = 119
        local v1341, v1342, v1343, v1344, v1345, v1346, v1347, v1348, v1349
        -- de-flattened dispatcher: 27 states (10, 12, 16, 28, 29, 30, 39, 40, 41, 76, 77, 98, 119, 123, 142, 143, 151, 170, 179, 189, 191, 206, 215, 216, 217, 238, 243)
        -- genuine detection loop (not a linear chain); entry state 119
        -- firing order (state -> successor; | = runtime branch):
        --   10->216, 12->151, 16->217|143, 28->ret, 29->77, 30->76, 39->143, 40->98
        --   41->170|29, 76->12|143, 77->10, 98->238, 119->40, 123->243, 142->123|189, 143->215
        --   151->142|28, 170->39, 179->16, 189->206, 191->179, 206->12|217, 215->41, 216->142|12
        --   217->30|170, 238->191, 243->189
        -- loop back-edge(s): 206->12, 206->217, 39->143; return state(s): 28
        while true do
            if state == 10 then
                v1348 = u1339[6][1]["Error"]
                state = 216
                v1343 = v1348.Connect
                v1349 = v1342
            elseif state == 12 then
                state = 151
                v1343 = u1339[9][1]["wait"]
                v1348 = 5
                v1344 = 161
                v1345 = 180
            elseif state == 16 then
                v1348, v1349 = v1348(v1349)
                v1346 = not v1348
                if v1346 then
                    state = 217
                else
                    state = 143
                end
            elseif state == 28 then
                return
            elseif state == 29 then
                local v1350 = u1339[6][1]
                v1343 = u1338.noop_la
                v1342 = v1350["Error"]
                state = 77
                v1341 = v1342.Connect
                v1344 = 124
                v1345 = 136
            elseif state == 30 then
                state = 76
                v1346 = u1339[12][1]
                v1347 = v1349
            elseif state == 39 then
                state = 143
                v1346(v1347)
            elseif state == 40 then
                state = 98
                v1343 = v1343(v1348)
            elseif state == 41 then
                v1341(v1342, v1343)
                if v1344 <= v1345 then
                    state = 170
                else
                    state = 29
                end
            elseif state == 76 then
                v1346(v1347)
                if v1345 < v1344 then
                    state = 12
                else
                    state = 143
                end
            elseif state == 77 then
                state = 10
                v1341(v1342, v1343)
                v1342 = u1338:changelog_fullname_check({ u1339[1], u1339[12] })
                v1341 = nil
            elseif state == 98 then
                state = 238
                v1341(v1342, v1343)
            elseif state == 119 then
                state = 40
                v1342 = u1339[3][1]
                v1341 = u1339[5][1]["insert"]
                v1348 = "RBXScriptSignality"
                v1343 = u1339[2][1]
                v1344 = 13
                v1345 = 107
            elseif state == 123 then
                v1343 = v1341.Disconnect
                state = 243
                v1348 = v1341
            elseif state == 142 then
                if v1341 then
                    state = 123
                else
                    state = 189
                end
            elseif state == 143 then
                state = 215
                v1344 = 202
                v1345 = 147
            elseif state == 151 then
                v1343 = v1343(v1348)
                if v1343 then
                    state = 142
                else
                    state = 28
                end
            elseif state == 170 then
                state = 39
                v1346 = u1339[12][1]
                v1347 = "Unknown."
            elseif state == 179 then
                v1341 = { [3] = 1, [1] = v1341 }
                state = 16
                v1341[2] = v1341
                v1342 = { [3] = 1, [1] = v1342 }
                v1342[2] = v1342
                v1343 = { [3] = 1, [1] = v1343 }
                v1343[2] = v1343
                v1349 = u1338:signal_connect_wrapper({ u1339[10], v1341, u1339[12], v1342, u1339[8], u1339[11], v1343, u1339[7], u1339[1] })
                v1348 = u1339[1][1]
            elseif state == 189 then
                state = 206
                v1348 = u1339[6][1]["Error"]
                v1343 = v1348.Connect
                v1349 = v1342
                v1341 = nil
            elseif state == 191 then
                state = 179
                v1341 = v1341(v1342, v1343)
                v1343 = "RBXScriptSignal"
                v1342 = "Error"
            elseif state == 206 then
                v1341 = v1343(v1348, v1349)
                if v1344 <= v1345 then
                    state = 12
                else
                    state = 217
                end
                v1343 = v1341
            elseif state == 215 then
                state = 41
                local v1352 = u1339[6][1]
                v1343 = u1338.noop_ja
                v1342 = v1352["Error"]
                v1341 = v1342.Connect
            elseif state == 216 then
                v1341 = v1343(v1348, v1349)
                if v1345 <= v1344 then
                    state = 142
                else
                    state = 12
                end
                v1343 = v1341
            elseif state == 217 then
                if v1349 then
                    state = 30
                else
                    state = 170
                end
            elseif state == 238 then
                v1343 = "ScriptContext"
                v1342 = u1339[4][1]
                state = 191
                v1341 = v1342.GetService
            elseif state == 243 then
                state = 189
                v1343(v1348)
            end
        end
    end
end
env.tostring_wrapper = function(u1353, u1354)
    -- env.tostring_wrapper  (original key: Pb)
    -- kind: wrapper
    -- Thin wrapper forwarding to tostring.
    return function()
        return tostring(u1354[1][1])
    end
end
env.gcinfo_hook_detection = function(u1359, u1360)
    -- env.gcinfo_hook_detection  (original key: _b)
    -- kind: closure_builder
    -- Uses gcinfo/memory signals to detect hooks.
    -- u1360[1][1] ~ task (used via wait)
    return function()
        local v1362, v1363, v1364, v1365
        while true do
            v1362 = u1360[1][1]["wait"]
            v1365 = 10
            v1362 = v1362(v1365)
            if v1362 then
                v1362 = u1360[3][1]
                v1362 = v1362()
                v1365 = u1360[3][1]
                v1365 = v1365()
                if v1362 ~= v1365 then
                    u1360[2][1]("nice gcinfo hook!")
                end
            else
                return
            end
        end
    end
end
env.noop_kb = function()

end
env.set_name_from_callback = function(u1367, u1368)
    -- env.set_name_from_callback  (original key: Mc)
    -- kind: closure_builder
    -- Sets an instance Name from a callback-provided value.
    return function()
        local v1371 = u1368[1][1]
        local v1372 = u1368[2][1]()
        v1371["Name"] = v1372
    end
end
env.parse_rbxasset_id = function(u1373, u1374)
    -- env.parse_rbxasset_id  (original key: Cc)
    -- kind: closure_builder
    -- Parses an rbxasset:// id string into a numeric asset id.
    -- u1374[1][1] ~ string (used via find)
    return function(p1375)
        local v1377, v1378, v1379, v1380, v1381
        v1378 = p1375.match
        v1379 = "^rbxasset://([^/]+)"
        v1377 = p1375
        v1377 = v1378(v1377, v1379)
        if v1377 then
            v1378 = v1377
            v1380 = u1374[2][1]
            v1379 = u1374[1][1]["find"]
            v1381 = v1378
            v1379 = v1379(v1380, v1381)
            if not v1379 then
                return true
            else
                return false
            end
        else
            v1378 = v1377
            if v1377 then
                return true
            else
                return false
            end
        end
    end
end
env.anticheat_gui_setup = function(u1383, u1384)
    -- env.anticheat_gui_setup  (original key: J)
    -- kind: closure_builder
    -- Sets up the anticheat GUI elements.
    -- u1384[11][1] ~ task (used via wait, defer)
    return function()
        local state = 77
        local v1386 = nil
        local function create_gui_button(p929, p930, p931)
            local v933, v934
            local function reset_gui_button_flag()
                v934[1] = false
                return v934[1]
            end
            local function set_gui_button_flag()
                v934[1] = true
            end
            local v937, v938, v939, v940, v941
            v933 = Instance["new"]
            v934 = "TextButton"
            v933 = v933(v934)
            local v943 = "Name"
            v933[v943] = p929
            v933["Position"] = p930
            v933["Size"] = p931
            while true do
                local v944 = "BackgroundTransparency"
                v933[v944] = 0.99
                v933["BorderSizePixel"] = 0
                v933["Text"] = ""
                v940 = 173
                v941 = 58
                v934 = false
                v933["AutoButtonColor"] = v934
                local v942 = true
                v933["Visible"] = v942
                v933["Active"] = v942
                v933["Selectable"] = false
                v934 = v1386[1]
                if 156 < 39 then

                else
                    break
                end
            end
            while true do
                v933["Parent"] = v934
                v934 = { [3] = 1, [1] = false }
                v934[2] = v934
                v933["MouseButton1Down"].Connect(v933["MouseButton1Down"], set_gui_button_flag)
                if v940 <= v941 then

                else
                    return v933, reset_gui_button_flag
                end
            end
        end
        local v1387, v1388, v1389, v1390, v1391, v1392, v1393, v1394, v1395, v1396, v1397, v1398, v1399, v1400, v1401, v1402
        local function on_gui_mouse_input(p255, p256)
            local function read_dev_console_visible()
                local v442 = v1389[1]
                local v444 = v442.GetCore(v442, "DevConsoleVisible")
                v1391[1] = v444
            end
            local v258, v259, v260, v261, v262, v263, v264, v265, v266
            local function check_button_clicked()
                local v705, v706
                u1384[11][1]["wait"](0.05)
                v706 = v266[1]["Clicked"]
                v706 = v706()
                if not v706 then
                    v706 = 1
                    v1387[1] = v1387[1] + v706
                    if v706 <= v1387[1] then
                        u1384[15][1]("Unidentified object. [0x1]")
                        return
                    else
                        v1402[1] = false
                        return
                    end
                else
                    while true do
                        v705 = 0
                        v1387[1] = 0
                        if 128 <= v705 then

                        else
                            v1402[1] = false
                            return
                        end
                    end
                end
            end
            local v267, v268
            if p255["UserInputType"] ~= Enum["UserInputType"]["MouseButton1"] then
                return
            else
                u1384[12][1](read_dev_console_visible)
                if v1391[1] then
                    return
                else
                    if v1402[1] then
                        return
                    else
                        v258 = v1401[1]
                        v267 = v258.GetMouseLocation
                        v267 = v267(v258)
                        v259 = v1399[1]
                        v258 = u1384[2][1]
                        local v269, v270, v271 = v258(v259)
                        local v272
                        v258, v259, v272 = u1383.generic_iterator(v269, v270, v271)
                        v260, v266 = v258(v259, v272)
                        if v260 == nil then

                        else
                            while true do
                                v266 = { [3] = 1, [1] = v266 }
                                v266[2] = v266
                                v268 = v266[1]["Button"]
                                v261 = v268["Visible"]
                                v265 = 247
                                v264 = 53
                                if v261 then
                                    v261 = v1398[1]
                                    v263 = v267
                                    v262 = v268
                                    v261 = v261(v262, v263)
                                    if v264 < v265 then
                                        if v261 then
                                            break
                                        else
                                            v260, v266 = v258(v259, v260)
                                            if v260 == nil then
                                                return
                                            end
                                        end
                                    else
                                        v260, v266 = v258(v259, v260)
                                        if v260 == nil then
                                            return
                                        end
                                    end
                                else
                                    if v261 then
                                        break
                                    else
                                        v260, v266 = v258(v259, v260)
                                        if v260 == nil then
                                            return
                                        end
                                    end
                                end
                            end
                            v1402[1] = true
                            u1384[11][1]["defer"](check_button_clicked)
                        end
                        return
                    end
                end
            end
        end
        local v1403 = nil
        local function gui_point_in_rect(p1497, p1498)
            local v1500, v1501, v1502, v1503, v1504, v1505, v1506, v1507
            while true do
                v1503 = p1497["AbsoluteSize"]
                v1501 = v1403[1]
                v1504 = p1497["AbsolutePosition"]
                v1500 = v1501.GetGuiInset
                v1506 = 107
                v1505 = 42
                v1500 = v1500(v1501)
                v1507 = v1500.Y
                v1502 = p1498.Y
                v1501 = v1502 - v1507
                v1507 = p1498.X
                v1502 = v1504.X <= v1507
                if v1502 then
                    v1507 = p1498.X
                    v1502 = v1507 <= v1504.X + v1503.X
                    if v1505 < v1506 then
                        v1506 = 226
                        v1505 = 220
                        if v1502 then
                            v1507 = v1504.Y
                            v1502 = v1507 <= v1501
                            if v1506 <= v1505 then
                                return v1502
                            else
                                v1506 = 168
                                v1505 = 223
                                if v1502 then
                                    v1507 = v1504.Y + v1503.Y
                                    v1502 = v1501 <= v1507
                                    if v1506 < v1505 then
                                        return v1502
                                    end
                                else
                                    return v1502
                                end
                            end
                        else
                            v1506 = 168
                            v1505 = 223
                            if v1502 then
                                v1507 = v1504.Y + v1503.Y
                                v1502 = v1501 <= v1507
                                if v1506 < v1505 then
                                    return v1502
                                end
                            else
                                return v1502
                            end
                        end
                    else
                        v1507 = v1504.Y + v1503.Y
                        v1502 = v1501 <= v1507
                        if v1506 < v1505 then
                            return v1502
                        end
                    end
                else
                    v1506 = 226
                    v1505 = 220
                    if v1502 then
                        v1507 = v1504.Y
                        v1502 = v1507 <= v1501
                        if v1506 <= v1505 then
                            return v1502
                        else
                            v1506 = 168
                            v1505 = 223
                            if v1502 then
                                v1507 = v1504.Y + v1503.Y
                                v1502 = v1501 <= v1507
                                if v1506 < v1505 then
                                    return v1502
                                end
                            else
                                return v1502
                            end
                        end
                    else
                        v1506 = 168
                        v1505 = 223
                        if v1502 then
                            v1507 = v1504.Y + v1503.Y
                            v1502 = v1501 <= v1507
                            if v1506 < v1505 then
                                return v1502
                            end
                        else
                            return v1502
                        end
                    end
                end
            end
        end
        local v1404, v1405, v1406, v1407, v1408, v1409
        -- de-flattened dispatcher: 49 states (0, 3, 12, 14, 15, 17, 23, 26, 28, 37, 39, 41, 53, 54, 61, 66, 71, 73, 75, 77, 84, 87, 92, 94, 96, 101, 108, 131, 138, 143, 152, 159, 163, 165, 178, 192, 198, 200, 205, 207, 229, 230, 242, 243, 245, 246, 251, 252, 253)
        -- genuine detection loop (not a linear chain); entry state 77
        -- firing order (state -> successor; | = runtime branch):
        --   0->143, 3->200, 12->75, 14->159, 15->152, 17->26, 23->53, 26->230
        --   28->ret, 37->3, 39->165|243, 41->192, 53->205, 54->37|200, 61->229, 66->84
        --   71->54, 73->71, 75->15, 77->12, 84->14, 87->251, 92->253, 94->66
        --   96->207, 101->73|96, 108->0, 131->28|87, 138->246, 143->0|198, 152->61, 159->101|54
        --   163->246, 165->163, 178->101|242, 192->131|245, 198->252, 200->108, 205->17, 207->54|73
        --   229->41, 230->ret, 242->23, 243->138, 245->131, 246->94|143, 251->92, 252->178
        --   253->39|246
        -- loop back-edge(s): 143->0, 178->101; return state(s): 28, 230
        while true do
            if state == 0 then
                v1386[1]["ResetOnSpawn"] = false
                v1386[1]["IgnoreGuiInset"] = true
                v1387 = 2147483647
                v1386[1]["DisplayOrder"] = 2147483647
                local v1410 = v1386[1]
                local v1411 = "Parent"
                state = 143
                v1410[v1411] = v1388
                v1405 = 89
            elseif state == 3 then
                v1386 = { [3] = 1, [1] = v1386(v1387) }
                v1386[2] = v1386
                state = 200
                v1402 = "Pritiot_"
            elseif state == 12 then
                state = 75
                v1389 = v1389(v1390)
            elseif state == 14 then
                state = 159
                v1391, v1392 = v1391(v1392)
            elseif state == 15 then
                v1401 = { [3] = 1, [1] = u1384[4][1] }
                v1401[2] = v1401
                state = 152
                v1389 = u1384[1][1]
                v1390 = "GuiService\0"
                v1403 = v1389.GetService
                v1406 = 12
                v1407 = 105
            elseif state == 17 then
                state = 26
            elseif state == 23 then
                state = 53
                v1393 = u1383.box_values(v1393(v1394, v1395, v1396, v1397))
            elseif state == 26 then
                v1400(v1393, v1394)
                v1394 = on_gui_mouse_input
                v1393 = v1401[1]["InputBegan"]
                state = 230
                v1400 = v1393.Connect
            elseif state == 28 then
                return
            elseif state == 37 then
                v1386 = Instance["new"]
                state = 3
                v1387 = "ScreenGui"
            elseif state == 39 then
                if v1392 then
                    state = 165
                else
                    state = 243
                end
            elseif state == 41 then
                v1388 = v1390.WaitForChild
                state = 192
                v1387 = "PlayerGui"
                v1386 = v1390
            elseif state == 53 then
                state = 205
            elseif state == 54 then
                if v1404 <= v1405 then
                    state = 37
                else
                    state = 200
                end
                v1406 = 182
                v1407 = 141
            elseif state == 61 then
                v1403 = { [3] = 1, [1] = v1403 }
                state = 229
                v1403[2] = v1403
                v1388 = "StarterGui\0"
                v1390 = u1384[1][1]
                v1389 = v1390.GetService
            elseif state == 66 then
                v1386 = v1386(v1387)
                state = 84
                v1387 = "AutoLocalize"
            elseif state == 71 then
                state = 54
                v1398(v1399)
            elseif state == 73 then
                state = 71
                v1398 = u1384[15][1]
                v1399 = v1392
            elseif state == 75 then
                state = 15
                v1401(v1403, v1389)
            elseif state == 77 then
                state = 12
                v1389 = u1384[14][1]
                v1403 = u1384[3][1]
                v1390 = "I Hate Formulas"
                v1401 = table["insert"]
            elseif state == 84 then
                v1386 = { [3] = 1, [1] = v1386 }
                state = 14
                v1386[2] = v1386
                v1387 = { [3] = 1, [1] = v1387 }
                v1387[2] = v1387
                v1402 = { [3] = 1, [1] = "boolean" }
                v1402[2] = v1402
                v1391 = u1384[12][1]
                v1392 = u1383:signal_connect_wrapper({ u1384[8], v1386, u1384[15], v1387, u1384[7], u1384[6], v1402, u1384[13], u1384[12] })
            elseif state == 87 then
                state = 251
                v1387 = "ScreenGui"
                v1386 = Instance["new"]
            elseif state == 92 then
                v1386 = { [3] = 1, [1] = v1386 }
                v1386[2] = v1386
                v1387 = { [3] = 1, [1] = v1387 }
                v1387[2] = v1387
                v1402 = { [3] = 1, [1] = v1402 }
                state = 253
                v1402[2] = v1402
                v1391 = u1384[12][1]
                v1392 = u1383:signal_connect_wrapper({ u1384[8], v1386, u1384[15], v1387, u1384[7], u1384[6], v1402, u1384[13], u1384[12] })
                v1405 = 210
                v1404 = 52
            elseif state == 94 then
                state = 66
                v1387 = "ScreenGui"
                v1386 = Instance["new"]
            elseif state == 96 then
                state = 207
                v1399 = "Unknown."
                v1398 = u1384[15][1]
            elseif state == 101 then
                if v1392 then
                    state = 73
                else
                    state = 96
                end
            elseif state == 108 then
                v1391 = v1391(v1392, v1398)
                state = 0
                v1387 = v1402 .. v1391
                v1386[1]["Name"] = v1387
            elseif state == 131 then
                if v1386 then
                    state = 28
                else
                    state = 87
                end
            elseif state == 138 then
                state = 246
                v1398(v1399)
            elseif state == 143 then
                v1387 = { [3] = 1, [1] = 0 }
                v1387[2] = v1387
                v1402 = { [3] = 1, [1] = false }
                v1402[2] = v1402
                v1391 = { [3] = 1, [1] = nil }
                v1391[2] = v1391
                v1392 = create_gui_button
                if v1406 < v1407 then
                    state = 0
                else
                    state = 198
                end
            elseif state == 152 then
                state = 61
                v1403 = v1403(v1389, v1390)
            elseif state == 159 then
                v1398 = not v1391
                if v1398 then
                    state = 101
                else
                    state = 54
                end
                v1405 = 167
                v1404 = 47
            elseif state == 163 then
                state = 246
                v1398(v1399)
            elseif state == 165 then
                state = 163
                v1398 = u1384[15][1]
                v1399 = v1392
            elseif state == 178 then
                v1400 = v1400(v1393, v1394, v1395, v1396)
                if v1405 < v1393 then
                    state = 101
                else
                    state = 242
                end
            elseif state == 192 then
                v1388 = v1388(v1386, v1387)
                v1386 = v1401[1]["TouchEnabled"]
                if v1386 then
                    state = 131
                else
                    state = 245
                end
            elseif state == 198 then
                v1398 = { [3] = 1, [1] = gui_point_in_rect }
                v1398[2] = v1398
                state = 252
                v1399 = { [3] = 1, [1] = {} }
                v1399[2] = v1399
                v1409 = "Pritiot_IY"
                v1408 = v1392
            elseif state == 200 then
                state = 108
                v1391 = math["random"]
                v1398 = 99999
                v1392 = 10000
            elseif state == 205 then
                v1408, v1409 = v1408(v1409, v1400, u1383.unbox_values(v1393))
                v1400 = table["insert"]
                v1394 = {}
                v1393 = v1399[1]
                local v1414 = "Button"
                state = 17
                v1394[v1414] = v1408
                v1394["Clicked"] = v1409
            elseif state == 207 then
                v1398(v1399)
                if v1406 <= v1407 then
                    state = 54
                else
                    state = 73
                end
            elseif state == 229 then
                state = 41
                v1389 = { [3] = 1, [1] = v1389(v1390, v1388) }
                v1389[2] = v1389
                v1390 = u1384[10][1]
            elseif state == 230 then
                v1400(v1393, v1394)
                return
            elseif state == 242 then
                v1394 = 0
                v1393 = UDim2["new"]
                state = 23
                v1396 = 0
                v1395 = 250
                v1397 = 220
            elseif state == 243 then
                state = 138
                v1398 = u1384[15][1]
                v1399 = "Unknown."
            elseif state == 245 then
                v1387 = v1401[1]["MouseEnabled"]
                state = 131
                v1386 = not v1387
            elseif state == 246 then
                if v1404 < v1405 then
                    state = 94
                else
                    state = 143
                end
            elseif state == 251 then
                v1386 = v1386(v1387)
                v1387 = "DisplayOrder"
                state = 92
                v1402 = "number"
            elseif state == 252 then
                state = 178
                v1395 = 1
                v1400 = UDim2["new"]
                v1393 = 1
                v1394 = -250
                v1396 = -220
            elseif state == 253 then
                v1391, v1392 = v1391(v1392)
                v1398 = not v1391
                if v1398 then
                    state = 39
                else
                    state = 246
                end
            end
        end
    end
end
env.descendant_blacklist_monitor = function(u1415, u1416)
    -- env.descendant_blacklist_monitor  (original key: t)
    -- kind: closure_builder
    -- Monitors descendants against a blacklist.
    -- u1416[5][1] ~ table (used via insert)
    -- u1416[4][1] ~ Roblox Instance (used via descendantAdded)
    return function()
        local v1418, v1419, v1420, v1421, v1422, v1423, v1424, v1425, v1426
        while true do
            v1425 = u1416[3][1]
            v1426 = u1416[14][1]
            v1418 = "BlacklistMethods"
            v1424 = u1416[5][1]["insert"]
            v1426 = v1426(v1418)
            v1424(v1425, v1426)
            v1424 = { [3] = 1, [1] = u1416[4][1] }
            v1424[2] = v1424
            v1425 = { [3] = 1, [1] = "DescendantAdded" }
            v1425[2] = v1425
            v1426 = { [3] = 1, [1] = "RBXScriptSignal" }
            v1426[2] = v1426
            v1419 = u1415:signal_connect_wrapper({ u1416[10], v1424, u1416[12], v1425, u1416[8], u1416[11], v1426, u1416[7], u1416[1] })
            v1418 = u1416[1][1]
            v1420 = 49
            v1421 = 61
            v1418, v1419 = v1418(v1419)
            if not v1418 then
                if v1419 then
                    u1416[12][1](v1419)
                else
                    u1416[12][1]("Unknown.")
                end
            end
            if v1420 <= v1421 then
                break
            end
        end
        v1425 = u1416[4][1]["descendantAdded"]
        v1426 = u1415:classname_defer_check({ u1416[6], u1416[13], u1416[5], u1416[9], u1416[2], u1416[12] })
        v1425.Connect(v1425, v1426)
        return
    end
end
env.remotefunction_fire_test = function(u1431, u1432)
    -- env.remotefunction_fire_test  (original key: Ka)
    -- kind: closure_builder
    -- Tests RemoteFunction fire behaviour.
    -- u1432[1][1] ~ Roblox Remote (used via FireServer)
    return function()
        local v1434, v1435, v1436
        v1434 = u1432[1][1]["FireServer"]
        v1436 = "RemoteFunction"
        v1435 = u1432[2][1]["new"]
        v1435 = v1435(v1436)
        v1434(v1435, "test")
        return
    end
end
env.memo_bor_xorkey_gd = function(p1438, p1439, p1440, p1441)
    -- env.memo_bor_xorkey_gd  (original key: kd)
    -- kind: bitop
    -- Memoised bor(x,bxor(y,31425)) over cache gd; MBA-obfuscated.
    p1438.memo_cache_gd[p1441] = -p1438.bit_bxor(p1438.bit_bxor(31425, p1440), p1439) + (p1438.bit_bnot(p1438.bit_band(p1438.bit_bnot(p1438.bit_bxor(31425, p1440)), p1438.bit_bnot(p1439))) + p1438.bit_band(p1438.bit_bnot(p1439), p1438.bit_bxor(31425, p1440)) + p1439 + -p1438.bit_band(p1438.bit_bxor(31425, p1440), p1439))
    return p1438.memo_cache_gd[p1441]
end
env.memo_cache_sd = {}
env.fire_server_lower_bait = function(u1442, u1443)
    -- env.fire_server_lower_bait  (original key: Ia)
    -- kind: closure_builder
    -- FireServer bait with lowercase argument probe.
    return function()
        local v1446 = u1443[1][1]
        v1446["fireserver"](v1446, "test")
    end
end
env.index_metatable_setup = function(u1448, u1449)
    -- env.index_metatable_setup  (original key: F)
    -- kind: closure_builder
    -- Sets up an __index metatable trap.
    return function()
        local v1451, v1452, v1453, v1454, v1455
        v1451 = u1449[1][1]
        v1451 = { [3] = 1, [1] = v1451() }
        v1451[2] = v1451
        v1453 = {}
        v1452 = u1449[3][1]
        v1455 = v1453
        v1454 = {}
        local v1456 = u1448:module_script_resolve({ u1449[2], v1451, u1449[4] })
        v1454["__index"] = v1456
        v1452(v1453, v1454)
        setfenv(1, v1455)
        return
    end
end
env.newindex_trigger_setup = function()
    -- env.newindex_trigger_setup  (original key: Xb)
    -- kind: closure_builder
    -- Sets up a __newindex trigger trap.
    local v1459, v1460, v1461, v1462, v1463, v1464, v1465
    while true do
        v1459 = {}
        v1460 = setmetatable
        v1461 = v1459
        v1462 = {}
        v1463 = {}
        v1464 = 96
        v1465 = 188
        local v1467 = "__newindex"
        v1462[v1467] = v1463
        v1460(v1461, v1462)
        v1462 = {}
        local v1466 = "__newindex"
        v1462[v1466] = v1459
        v1460(v1463, v1462)
        v1460 = true
        if v1464 <= v1465 then
            v1459["trigger"] = v1460
            return
        end
    end
end
env.memo_string_xor_sd = function(p1468, p1469, p1470, p1471)
    -- env.memo_string_xor_sd  (original key: ud)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Oc over cache sd.
    p1468.memo_cache_sd[p1471] = p1468.make_xor_decoder_alt(p1469, p1470)
    return p1468.memo_cache_sd[p1471]
end
env.wait_3 = function(u1472, u1473)
    -- env.wait_3  (original key: T)
    -- kind: closure_builder
    -- Waits ~3 seconds before continuing a probe.
    -- u1473[1][1] ~ task (used via wait)
    return function()
        u1473[1][1]["wait"](3)
    end
end
env.call_game_marker_method = function(u1477, u1478)
    -- env.call_game_marker_method  (original key: L)
    -- kind: closure_builder
    -- Invokes a marker method on the game object.
    return function()
        local v1481 = u1478[1][1]
        v1481.____(v1481)
    end
end
env.jumpheight_change_check = function(u1482, u1483)
    -- env.jumpheight_change_check  (original key: da)
    -- kind: closure_builder
    -- Checks JumpHeight against expected bounds.
    -- u1483[1][1] ~ Roblox Humanoid (used via JumpHeight, jumpheight)
    return function()
        local v1485, v1486
        local v1487 = u1483[1][1]
        if v1487["jumpHeight"] ~= v1487["JumpHeight"] then
            u1483[2][1]("Nice change. [0x1]")
            if u1483[1][1]["jumpheight"] ~= nil then
                u1483[2][1]("Nice change. [0x3]")
                if 10 < u1483[1][1]["JumpHeight"] then
                    u1483[2][1]("Unauthorized action [0x5]")
                    return
                else
                    return
                end
            else
                if 10 < u1483[1][1]["JumpHeight"] then
                    u1483[2][1]("Unauthorized action [0x5]")
                    return
                else
                    return
                end
            end
        else
            if u1483[1][1]["jumpheight"] ~= nil then
                u1483[2][1]("Nice change. [0x3]")
                if 10 < u1483[1][1]["JumpHeight"] then
                    u1483[2][1]("Unauthorized action [0x5]")
                    return
                else
                    return
                end
            else
                if 10 < u1483[1][1]["JumpHeight"] then
                    u1483[2][1]("Unauthorized action [0x5]")
                    return
                else
                    return
                end
            end
        end
    end
end
env.assert_check_pair = function(u1488, u1489)
    -- env.assert_check_pair  (original key: G)
    -- kind: closure_builder
    -- Runs a pair of assertions as an integrity check.
    return function()
        local state = 93
        local v1491, v1492, v1493, v1494
        v1492 = u1489[1][1]
        v1493 = u1488.trip_assert_true
        v1492, v1493 = v1492(v1493)
        v1494 = u1488.trip_assert_false
        v1491 = u1489[1][1]
        v1491, v1494 = v1491(v1494)
        if not v1492 then

        else
            if v1491 then

            else

            end
        end
        if state < 224 then
            return true
        end
        if state > 224 then
            return false
        end
        return false
    end
end
env.gui_bounds_check = function(u1495, u1496)
    -- env.gui_bounds_check  (original key: kc)
    -- kind: closure_builder
    -- Validates GUI element bounds/position.
    return function(p1497, p1498)
        local v1500, v1501, v1502, v1503, v1504, v1505, v1506, v1507
        while true do
            v1503 = p1497["AbsoluteSize"]
            v1501 = u1496[1][1]
            v1504 = p1497["AbsolutePosition"]
            v1500 = v1501.GetGuiInset
            v1506 = 107
            v1505 = 42
            v1500 = v1500(v1501)
            v1507 = v1500.Y
            v1502 = p1498.Y
            v1501 = v1502 - v1507
            v1507 = p1498.X
            v1502 = v1504.X <= v1507
            if v1502 then
                v1507 = p1498.X
                v1502 = v1507 <= v1504.X + v1503.X
                if v1505 < v1506 then
                    v1506 = 226
                    v1505 = 220
                    if v1502 then
                        v1507 = v1504.Y
                        v1502 = v1507 <= v1501
                        if v1506 <= v1505 then
                            return v1502
                        else
                            v1506 = 168
                            v1505 = 223
                            if v1502 then
                                v1507 = v1504.Y + v1503.Y
                                v1502 = v1501 <= v1507
                                if v1506 < v1505 then
                                    return v1502
                                end
                            else
                                return v1502
                            end
                        end
                    else
                        v1506 = 168
                        v1505 = 223
                        if v1502 then
                            v1507 = v1504.Y + v1503.Y
                            v1502 = v1501 <= v1507
                            if v1506 < v1505 then
                                return v1502
                            end
                        else
                            return v1502
                        end
                    end
                else
                    v1507 = v1504.Y + v1503.Y
                    v1502 = v1501 <= v1507
                    if v1506 < v1505 then
                        return v1502
                    end
                end
            else
                v1506 = 226
                v1505 = 220
                if v1502 then
                    v1507 = v1504.Y
                    v1502 = v1507 <= v1501
                    if v1506 <= v1505 then
                        return v1502
                    else
                        v1506 = 168
                        v1505 = 223
                        if v1502 then
                            v1507 = v1504.Y + v1503.Y
                            v1502 = v1501 <= v1507
                            if v1506 < v1505 then
                                return v1502
                            end
                        else
                            return v1502
                        end
                    end
                else
                    v1506 = 168
                    v1505 = 223
                    if v1502 then
                        v1507 = v1504.Y + v1503.Y
                        v1502 = v1501 <= v1507
                        if v1506 < v1505 then
                            return v1502
                        end
                    else
                        return v1502
                    end
                end
            end
        end
    end
end
env.init_string_decoders = function(p1508, ...)
    -- env.init_string_decoders  (original key: Qd)
    -- kind: utility
    -- Initialises the string decoder closures/factories used across the environment.
    local v1509 = p1508:make_xor_decoder()
    local v1510 = p1508:make_block5_decoder()
    local v1511 = p1508:make_xor_decoder_alt()
    p1508.make_xor_decoder = v1509
    p1508.make_block5_decoder = v1510
    p1508.make_xor_decoder_alt = v1511
    return p1508:anticheat_main_loop()(...)
end
env.set_walkspeed_16 = function(u1512, u1513)
    -- env.set_walkspeed_16  (original key: ea)
    -- kind: closure_builder
    -- Sets a humanoid WalkSpeed property (value 16) as an integrity probe.
    -- u1513[1][1] ~ Roblox Humanoid (used via WalkSpeed)
    return function()
        u1513[1][1]["WalkSpeed"] = 16
    end
end
env.memo_string_xor_ed = function(p1514, p1515, p1516, p1517)
    -- env.memo_string_xor_ed  (original key: Fd)
    -- kind: string_decode
    -- Memoised per-byte XOR string decoder delegating to factory Oc over cache Ed.
    p1514.memo_cache_ed[p1517] = p1514.make_xor_decoder_alt(p1515, p1516)
    return p1514.memo_cache_ed[p1517]
end
env.run_bait_spawner = function(u1518, u1519)
    -- env.run_bait_spawner  (original key: eb)
    -- kind: closure_builder
    -- Runs the bait-call spawner routine.
    return function()
        local v1521, v1522
        v1521 = u1519[5][1]
        v1522 = u1518:spawn_bait_calls({ u1519[3], u1519[2], u1519[4], u1519[1], u1519[10], u1519[9], u1519[8], u1519[11], u1519[7], u1519[6] })
        local _, _ = v1521(v1522)
    end
end
env.trip_assert_true = function()
    -- env.trip_assert_true  (original key: ac)
    -- kind: wrapper
    -- Tripwire: asserts a condition expected to be true.
    assert(true)
end
env.noop_ja = function()

end
env.changelog_fullname_check = function(u1528, u1529)
    -- env.changelog_fullname_check  (original key: ma)
    -- kind: closure_builder
    -- Checks GetFullName against a changelog/expected value.
    return function(p1530, p1531, p1532)
        local v1534, v1535, v1536, v1537, v1538, v1539, v1540
        while true do
            p1532 = { [3] = 1, [1] = p1532 }
            p1532[2] = p1532
            v1538 = u1528:get_full_name({ p1532 })
            v1537 = u1529[1][1]
            v1537 = v1537(v1538)
            if not v1537 then
                v1536 = "changelogs:"
                v1534 = p1530.find
                v1535 = p1530
                v1539 = 126
                v1540 = 93
                v1534 = v1534(v1535, v1536)
                if not v1534 then
                    u1529[2][1]("Unknown string. [0x1]")
                    if v1539 <= v1540 then

                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end
    end
end
env.call_with_arg = function(u1541, u1542)
    -- env.call_with_arg  (original key: Y)
    -- kind: wrapper
    -- Thin wrapper forwarding a single argument to a bundled function.
    return function(p1543)
        u1542[1][1](p1543)
    end
end
env.module_script_resolve = function(u1547, u1548)
    -- env.module_script_resolve  (original key: _c)
    -- kind: closure_builder
    -- Resolves a ModuleScript return value.
    return function(p1549, p1550)
        local v1552, v1553
        v1552 = tostring
        v1553 = p1550
        v1553 = v1552(v1553)
        v1552 = v1553.lower
        v1552 = v1552(v1553)
        if v1552 == "script" then
            u1548[1][1](".")
            v1552 = u1548[3][1]["new"]
            v1553 = "ModuleScript"
            return v1552(v1553)
        else
            return u1548[2][1][p1550]
        end
    end
end
env.boot_handshake_fire = function(u1555, u1556)
    -- env.boot_handshake_fire  (original key: Ma)
    -- kind: closure_builder
    -- Fires an initial handshake to a remote on boot.
    return function()
        local v1558, v1559, v1561
        v1559 = "boot"
        v1558 = u1556[1][1]
        v1561 = v1558.WaitForChild
        v1559 = v1561(v1558, v1559)
        v1561 = v1559
        v1559.FireServer(v1559, u1556[2][1])
    end
end
env.make_xor_decoder_alt = function(p1562)
    -- env.make_xor_decoder_alt  (original key: Oc)
    -- kind: closure_builder
    -- Alternate factory returning a per-byte XOR string decoder closure.
    local l_string = string
    local byte = l_string.byte
    local bit32_bxor = bit32.bxor
    local function xor_decode_string_alt(p1301, p1302)
        local v1304, v1306, v1307, v1308, v1310, v1311, v1312, v1313
        v1306 = #p1301
        v1307 = 1
        v1308 = ""
        for v1304 = 0, v1306 - 1, 1 do
            v1306 = l_string.char
            v1310 = byte
            v1307 = bit32_bxor
            v1312 = v1304 + 1
            v1311 = p1301
            v1310 = v1310(v1311, v1312)
            v1311 = byte
            v1313 = v1304 % #p1302
            v1312 = p1302
            v1313 = v1313 + 1
            v1311 = p1562.box_values(v1311(v1312, v1313))
            v1307 = p1562.box_values(v1307(v1310, p1562.unbox_values(v1311)))
            v1306 = v1306(p1562.unbox_values(v1307))
            v1308 = v1308 .. v1306
        end
        return v1308
    end
    return xor_decode_string_alt
end
env.wait_5_loop = function(u1566, u1567)
    -- env.wait_5_loop  (original key: U)
    -- kind: closure_builder
    -- Loop with ~5 second waits between iterations.
    -- u1567[1][1] ~ task (used via wait)
    return function()
        local v1569, v1570
        while true do
            v1569 = u1567[1][1]["wait"]
            v1570 = 5
            v1569 = v1569(v1570)
            if v1569 then
                v1569 = u1567[2][1]
            else
                return
            end
        end
    end
end
env.write_fresh_table_key = function(p1571, u1572)
    -- env.write_fresh_table_key  (original key: Ib)
    -- kind: wrapper
    -- Writes a value into a freshly created table key.
    return function()
        u1572[1][1][{}] = 1
    end
end
env.localscript_name_check = function(u1573, u1574)
    -- env.localscript_name_check  (original key: Lc)
    -- kind: closure_builder
    -- Checks a LocalScript Name for expected value.
    return function()
        local v1576, v1577, v1578, v1579, v1580, v1581, v1582, v1583, v1584, v1585
        v1581 = u1574[1][1]
        v1580 = v1581.GetChildren
        local v1586, v1587, v1588 = v1580(v1581)
        local v1589
        v1580, v1581, v1589 = u1573.generic_iterator(v1586, v1587, v1588)
        v1584, v1585 = v1580(v1581, v1589)
        if v1584 == nil then

        else
            while true do
                v1585 = { [3] = 1, [1] = v1585 }
                v1585[2] = v1585
                v1583 = "LocalScript"
                v1577 = v1585[1].IsA
                v1582 = v1585[1]
                v1578 = 47
                v1579 = 253
                v1577 = v1577(v1582, v1583)
                if not v1577 then
                    v1576 = ypcall
                    v1577 = u1573:set_name_from_callback({ v1585, u1574[2] })
                    v1576(v1577)
                    if v1578 < v1579 then
                        v1584, v1585 = v1580(v1581, v1584)
                        if v1584 == nil then
                            return
                        end
                    else
                        return
                    end
                else
                    v1584, v1585 = v1580(v1581, v1584)
                    if v1584 == nil then
                        return
                    end
                end
            end
        end
        return
    end
end
env.kick_call_lower_mixed = function(u1590, u1591)
    -- env.kick_call_lower_mixed  (original key: fc)
    -- kind: closure_builder
    -- Builder that issues a kick with a lower/mixed-case message.
    return function()
        local v1594 = u1591[1][1]
        v1594["kiCk"](v1594, "test")
    end
end
env.bait_call_tsundere_femboy = function(u1596, u1597)
    -- env.bait_call_tsundere_femboy  (original key: Fb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        u1597[1][1]("TsundereFemboy")
    end
end
env.memo_add_ed = function(p1601, p1602, p1603, p1604)
    -- env.memo_add_ed  (original key: Jd)
    -- kind: bitop
    -- Memoised addition over cache Ed; MBA-obfuscated formula.
    p1601.memo_cache_ed[p1604] = p1602 + p1603
    return p1601.memo_cache_ed[p1604]
end
env.saveinstance_detection_1b = function(u1605, u1606)
    -- env.saveinstance_detection_1b  (original key: sa)
    -- kind: closure_builder
    -- Detects SaveInstance-style exploitation (variant 1b).
    return function(p1607)
        local v1609, v1610, v1611
        if p1607["ClassName"] == "UGCValidationService" then
            u1606[1][1]("Detected - Saveinstance [0x1].")
            while true do
                u1606[2][1]["new"]("Part", workspace)
            end
        end
        return
    end
end
env.memo_mul_sub_sd = function(p1613, p1614, p1615, p1616, p1617)
    -- env.memo_mul_sub_sd  (original key: vd)
    -- kind: bitop
    -- Memoised mul(x,sub(y,bxor(z,3872))) over cache sd; MBA-obfuscated.
    p1613.memo_cache_sd[p1617] = p1614 + p1614 * (p1615 - p1613.bit_bxor(3872, p1616)) + -p1614
    return p1613.memo_cache_sd[p1617]
end
env.classname_defer_check = function(u1618, u1619)
    -- env.classname_defer_check  (original key: ya)
    -- kind: closure_builder
    -- Checks ClassName with deferred validation.
    -- u1619[3][1] ~ string (used via find)
    -- u1619[4][1] ~ task (used via defer)
    return function(p1620)
        local v1622, v1623
        p1620 = { [3] = 1, [1] = p1620 }
        p1620[2] = p1620
        u1619[5][1] = true
        v1622 = u1619[3][1]["find"]
        v1623 = u1619[2][1]
        v1622 = v1622(v1623, p1620[1]["ClassName"])
        if v1622 then
            while true do
                v1622 = u1619[4][1]["defer"]
                v1623 = u1618:blacklisted_method_check({ u1619[1], u1619[6], p1620 })
                v1622(v1623)
                if 205 <= 138 then

                else
                    return
                end
            end
        end
        return
    end
end
env.bait_call_great_hook = function(u1628, u1629)
    -- env.bait_call_great_hook  (original key: qb)
    -- kind: closure_builder
    -- Builder invoking a bundled function with a bait string argument.
    return function()
        local v1633 = u1629[1][2]
        local v1634 = u1629[1][3]
        v1633[v1634] = true
        u1629[2][1]("Great hook bro")
    end
end
return env.init_string_decoders(env, ...)