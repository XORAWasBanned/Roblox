-- Path: ReplicatedStorage.Game.Client.Routine.RoutineSteps
local v1 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
local v2 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
local v_u_3 = bit32.bxor
local v_u_4 = bit32.band
local v_u_5 = bit32.bor
local v_u_6 = bit32.lshift
local v_u_7 = bit32.rshift
local v_u_8 = bit32.lrotate
local v_u_9 = v2.Code
local v_u_10 = v2.Note
local v_u_11 = v1.EachMax
return table.freeze({
	function(p12)
		local v_u_13 = p12[1]
		local v_u_14 = p12[2]
		return function(p15)
			-- upvalues: (copy) v_u_13, (copy) v_u_14
			p15[v_u_13] = p15[v_u_14]
			return nil
		end
	end,
	function(p16, p17)
		local v_u_18 = p16[1]
		local v_u_19 = p17.K[p16[2]]
		return function(p20)
			-- upvalues: (copy) v_u_18, (copy) v_u_19
			p20[v_u_18] = v_u_19
			return nil
		end
	end,
	function(p21)
		local v_u_22 = p21[1]
		return function(p23)
			-- upvalues: (copy) v_u_22
			p23[v_u_22] = nil
			return nil
		end
	end,
	function(p24)
		local v_u_25 = p24[1]
		local v_u_26 = p24[2]
		local v_u_27 = p24[3]
		return function(p28)
			-- upvalues: (copy) v_u_25, (copy) v_u_26, (copy) v_u_27
			p28[v_u_25] = p28[v_u_26] + p28[v_u_27]
			return nil
		end
	end,
	function(p29)
		local v_u_30 = p29[1]
		local v_u_31 = p29[2]
		local v_u_32 = p29[3]
		return function(p33)
			-- upvalues: (copy) v_u_30, (copy) v_u_31, (copy) v_u_32
			p33[v_u_30] = p33[v_u_31] - p33[v_u_32]
			return nil
		end
	end,
	function(p34)
		local v_u_35 = p34[1]
		local v_u_36 = p34[2]
		local v_u_37 = p34[3]
		return function(p38)
			-- upvalues: (copy) v_u_35, (copy) v_u_36, (copy) v_u_37
			p38[v_u_35] = p38[v_u_36] * p38[v_u_37]
			return nil
		end
	end,
	function(p39)
		local v_u_40 = p39[1]
		local v_u_41 = p39[2]
		local v_u_42 = p39[3]
		return function(p43)
			-- upvalues: (copy) v_u_40, (copy) v_u_41, (copy) v_u_42
			p43[v_u_40] = p43[v_u_41] / p43[v_u_42]
			return nil
		end
	end,
	function(p44)
		local v_u_45 = p44[1]
		local v_u_46 = p44[2]
		local v_u_47 = p44[3]
		return function(p48)
			-- upvalues: (copy) v_u_45, (copy) v_u_46, (copy) v_u_47
			p48[v_u_45] = p48[v_u_46] % p48[v_u_47]
			return nil
		end
	end,
	function(p49)
		local v_u_50 = p49[1]
		local v_u_51 = p49[2]
		local v_u_52 = p49[3]
		return function(p53)
			-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_52
			p53[v_u_50] = p53[v_u_51] // p53[v_u_52]
			return nil
		end
	end,
	function(p54, p55)
		local v_u_56 = p54[1]
		local v_u_57 = p54[2]
		local v_u_58 = p55.K[p54[3]]
		return function(p59)
			-- upvalues: (copy) v_u_56, (copy) v_u_57, (copy) v_u_58
			p59[v_u_56] = p59[v_u_57] + v_u_58
			return nil
		end
	end,
	function(p60, p61)
		local v_u_62 = p60[1]
		local v_u_63 = p60[2]
		local v_u_64 = p61.K[p60[3]]
		return function(p65)
			-- upvalues: (copy) v_u_62, (copy) v_u_63, (copy) v_u_64
			p65[v_u_62] = p65[v_u_63] - v_u_64
			return nil
		end
	end,
	function(p66, p67)
		local v_u_68 = p66[1]
		local v_u_69 = p66[2]
		local v_u_70 = p67.K[p66[3]]
		return function(p71)
			-- upvalues: (copy) v_u_68, (copy) v_u_69, (copy) v_u_70
			p71[v_u_68] = p71[v_u_69] * v_u_70
			return nil
		end
	end,
	function(p72, p73)
		local v_u_74 = p72[1]
		local v_u_75 = p72[2]
		local v_u_76 = p73.K[p72[3]]
		return function(p77)
			-- upvalues: (copy) v_u_74, (copy) v_u_75, (copy) v_u_76
			p77[v_u_74] = p77[v_u_75] % v_u_76
			return nil
		end
	end,
	function(p78)
		-- upvalues: (copy) v_u_3
		local v_u_79 = p78[1]
		local v_u_80 = p78[2]
		local v_u_81 = p78[3]
		return function(p82)
			-- upvalues: (copy) v_u_79, (copy) v_u_80, (copy) v_u_81, (ref) v_u_3
			p82[v_u_79] = v_u_3(p82[v_u_80], p82[v_u_81])
			return nil
		end
	end,
	function(p83)
		-- upvalues: (copy) v_u_4
		local v_u_84 = p83[1]
		local v_u_85 = p83[2]
		local v_u_86 = p83[3]
		return function(p87)
			-- upvalues: (copy) v_u_84, (copy) v_u_85, (copy) v_u_86, (ref) v_u_4
			p87[v_u_84] = v_u_4(p87[v_u_85], p87[v_u_86])
			return nil
		end
	end,
	function(p88)
		-- upvalues: (copy) v_u_5
		local v_u_89 = p88[1]
		local v_u_90 = p88[2]
		local v_u_91 = p88[3]
		return function(p92)
			-- upvalues: (copy) v_u_89, (copy) v_u_90, (copy) v_u_91, (ref) v_u_5
			p92[v_u_89] = v_u_5(p92[v_u_90], p92[v_u_91])
			return nil
		end
	end,
	function(p93)
		-- upvalues: (copy) v_u_6
		local v_u_94 = p93[1]
		local v_u_95 = p93[2]
		local v_u_96 = p93[3]
		return function(p97)
			-- upvalues: (copy) v_u_94, (copy) v_u_95, (copy) v_u_96, (ref) v_u_6
			p97[v_u_94] = v_u_6(p97[v_u_95], v_u_96)
			return nil
		end
	end,
	function(p98)
		-- upvalues: (copy) v_u_7
		local v_u_99 = p98[1]
		local v_u_100 = p98[2]
		local v_u_101 = p98[3]
		return function(p102)
			-- upvalues: (copy) v_u_99, (copy) v_u_100, (copy) v_u_101, (ref) v_u_7
			p102[v_u_99] = v_u_7(p102[v_u_100], v_u_101)
			return nil
		end
	end,
	function(p103)
		-- upvalues: (copy) v_u_8
		local v_u_104 = p103[1]
		local v_u_105 = p103[2]
		local v_u_106 = p103[3]
		return function(p107)
			-- upvalues: (copy) v_u_104, (copy) v_u_105, (copy) v_u_106, (ref) v_u_8
			p107[v_u_104] = v_u_8(p107[v_u_105], v_u_106)
			return nil
		end
	end,
	function(p108, p109)
		-- upvalues: (copy) v_u_3
		local v_u_110 = p108[1]
		local v_u_111 = p108[2]
		local v_u_112 = p109.K[p108[3]]
		return function(p113)
			-- upvalues: (copy) v_u_110, (copy) v_u_111, (copy) v_u_112, (ref) v_u_3
			p113[v_u_110] = v_u_3(p113[v_u_111], v_u_112)
			return nil
		end
	end,
	function(p114, p115)
		-- upvalues: (copy) v_u_4
		local v_u_116 = p114[1]
		local v_u_117 = p114[2]
		local v_u_118 = p115.K[p114[3]]
		return function(p119)
			-- upvalues: (copy) v_u_116, (copy) v_u_117, (copy) v_u_118, (ref) v_u_4
			p119[v_u_116] = v_u_4(p119[v_u_117], v_u_118)
			return nil
		end
	end,
	function(p120)
		local v_u_121 = p120[1]
		local v_u_122 = p120[2]
		local v_u_123 = p120[3]
		return function(p124)
			-- upvalues: (copy) v_u_121, (copy) v_u_122, (copy) v_u_123
			p124[v_u_121] = p124[v_u_122] == p124[v_u_123]
			return nil
		end
	end,
	function(p125)
		local v_u_126 = p125[1]
		local v_u_127 = p125[2]
		local v_u_128 = p125[3]
		return function(p129)
			-- upvalues: (copy) v_u_126, (copy) v_u_127, (copy) v_u_128
			p129[v_u_126] = p129[v_u_127] < p129[v_u_128]
			return nil
		end
	end,
	function(p130)
		local v_u_131 = p130[1]
		local v_u_132 = p130[2]
		local v_u_133 = p130[3]
		return function(p134)
			-- upvalues: (copy) v_u_131, (copy) v_u_132, (copy) v_u_133
			p134[v_u_131] = p134[v_u_132] <= p134[v_u_133]
			return nil
		end
	end,
	function(p135, p136)
		local v_u_137 = p135[1]
		local v_u_138 = p135[2]
		local v_u_139 = p136.K[p135[3]]
		return function(p140)
			-- upvalues: (copy) v_u_137, (copy) v_u_138, (copy) v_u_139
			p140[v_u_137] = p140[v_u_138] == v_u_139
			return nil
		end
	end,
	function(p141)
		local v_u_142 = p141[1]
		local v_u_143 = p141[2]
		return function(p144)
			-- upvalues: (copy) v_u_142, (copy) v_u_143
			p144[v_u_142] = not p144[v_u_143]
			return nil
		end
	end,
	function(p145)
		local v_u_146 = p145[1]
		local v_u_147 = p145[2]
		return function(p148)
			-- upvalues: (copy) v_u_146, (copy) v_u_147
			local v149 = v_u_146
			local v150 = p148[v_u_147]
			p148[v149] = math.abs(v150)
			return nil
		end
	end,
	function(p151)
		local v_u_152 = p151[1]
		local v_u_153 = p151[2]
		local v_u_154 = p151[3]
		return function(p155)
			-- upvalues: (copy) v_u_152, (copy) v_u_153, (copy) v_u_154
			p155[v_u_152] = p155[v_u_153] .. p155[v_u_154]
			return nil
		end
	end,
	function(p156)
		local v_u_157 = p156[1]
		local v_u_158 = p156[2]
		return function(p159)
			-- upvalues: (copy) v_u_157, (copy) v_u_158
			p159[v_u_157] = #p159[v_u_158]
			return nil
		end
	end,
	function(p160, p161)
		local v_u_162 = p160[1]
		local v_u_163 = p161.H[p160[2]]
		return function(p164)
			-- upvalues: (copy) v_u_162, (copy) v_u_163
			p164[v_u_162] = v_u_163()
			return nil
		end
	end,
	function(p165, p166)
		local v_u_167 = p165[1]
		local v_u_168 = p166.H[p165[2]]
		local v_u_169 = p165[3]
		return function(p170)
			-- upvalues: (copy) v_u_167, (copy) v_u_168, (copy) v_u_169
			p170[v_u_167] = v_u_168(p170[v_u_169])
			return nil
		end
	end,
	function(p171, p172)
		local v_u_173 = p171[1]
		local v_u_174 = p172.H[p171[2]]
		local v_u_175 = p171[3]
		local v_u_176 = p171[4]
		return function(p177)
			-- upvalues: (copy) v_u_173, (copy) v_u_174, (copy) v_u_175, (copy) v_u_176
			p177[v_u_173] = v_u_174(p177[v_u_175], p177[v_u_176])
			return nil
		end
	end,
	function(p178, p179)
		local v_u_180 = p178[1]
		local v_u_181 = p179.H[p178[2]]
		local v_u_182 = p178[3]
		local v_u_183 = p178[4]
		return function(p184)
			-- upvalues: (copy) v_u_180, (copy) v_u_181, (copy) v_u_182, (copy) v_u_183
			local v185 = v_u_180
			local v186 = v_u_181
			local v187 = v_u_182
			local v188 = v_u_182 + v_u_183 - 1
			p184[v185] = v186(table.unpack(p184, v187, v188))
			return nil
		end
	end,
	function(p189, p190)
		local v_u_191 = p189[1]
		local v_u_192 = p189[2]
		local v_u_193 = p190.S
		return function(p194)
			-- upvalues: (copy) v_u_191, (copy) v_u_193, (copy) v_u_192
			p194[v_u_191] = v_u_193[v_u_192]
			return nil
		end
	end,
	function(p195, p196)
		local v_u_197 = p195[1]
		local v_u_198 = p195[2]
		local v_u_199 = p196.S
		return function(p200)
			-- upvalues: (copy) v_u_199, (copy) v_u_197, (copy) v_u_198
			v_u_199[v_u_197] = p200[v_u_198]
			return nil
		end
	end,
	function(p201, p202)
		local v_u_203 = p201[1]
		local v_u_204 = p202.B[p201[2]]
		local v_u_205
		if p201[3] == 0 then
			v_u_205 = nil
		else
			v_u_205 = p202.B[p201[3]]
		end
		return v_u_205 and function(p206)
			-- upvalues: (copy) v_u_203, (copy) v_u_204, (copy) v_u_205
			if p206[v_u_203] then
				return v_u_204(p206)
			else
				return v_u_205(p206)
			end
		end or function(p207)
			-- upvalues: (copy) v_u_203, (copy) v_u_204
			if p207[v_u_203] then
				return v_u_204(p207)
			else
				return nil
			end
		end
	end,
	function(p208, p209)
		-- upvalues: (copy) v_u_11
		local v_u_210 = p208[1]
		local v_u_211 = p209.B[p208[2]]
		local v_u_212 = p208[3]
		local v_u_213 = p208[4]
		return function(p214)
			-- upvalues: (copy) v_u_210, (ref) v_u_11, (copy) v_u_212, (copy) v_u_213, (copy) v_u_211
			local v215 = p214[v_u_210]
			local v216 = #v215
			local v217 = v_u_11
			for v218 = 1, math.min(v216, v217) do
				local v219 = v_u_213
				p214[v_u_212] = v215[v218]
				p214[v219] = v218
				local v220 = v_u_211(p214)
				if v220 ~= 1 then
					if not v220 then
						continue
					end
					return v220
				end
			end
			return nil
		end
	end,
	function(p221)
		-- upvalues: (copy) v_u_9, (copy) v_u_10
		local v_u_222 = p221[1]
		local v_u_223 = p221[2]
		return v_u_223 == 0 and function(p224)
			-- upvalues: (ref) v_u_9, (ref) v_u_10, (copy) v_u_222
			local v225 = v_u_10
			p224[v_u_9] = p224[v_u_222]
			p224[v225] = nil
			return 2
		end or function(p226)
			-- upvalues: (ref) v_u_9, (ref) v_u_10, (copy) v_u_222, (copy) v_u_223
			local v227 = v_u_9
			local v228 = v_u_10
			local v229 = p226[v_u_222]
			local v230 = p226[v_u_223]
			p226[v227] = v229
			p226[v228] = v230
			return 2
		end
	end,
	function(p231, p232)
		-- upvalues: (copy) v_u_9, (copy) v_u_10
		local v_u_233 = p232.K[p231[1]]
		return function(p234)
			-- upvalues: (ref) v_u_9, (ref) v_u_10, (copy) v_u_233
			local v235 = v_u_10
			p234[v_u_9] = v_u_233
			p234[v235] = nil
			return 2
		end
	end,
	function()
		return function()
			return 1
		end
	end,
	function(p236)
		local v_u_237 = p236[1]
		return function(p238)
			-- upvalues: (copy) v_u_237
			p238[v_u_237] = {}
			return nil
		end
	end,
	function(p239)
		local v_u_240 = p239[1]
		local v_u_241 = p239[2]
		return function(p242)
			-- upvalues: (copy) v_u_240, (copy) v_u_241
			local v243 = p242[v_u_240]
			v243[#v243 + 1] = p242[v_u_241]
			return nil
		end
	end,
	function(p244, p245)
		local v_u_246 = p244[1]
		local v_u_247 = p244[2]
		local v_u_248 = p245.K[p244[3]]
		return function(p249)
			-- upvalues: (copy) v_u_246, (copy) v_u_247, (copy) v_u_248
			p249[v_u_246] = table.concat(p249[v_u_247], v_u_248)
			return nil
		end
	end,
	function(p250, p251)
		local v_u_252 = p250[1]
		local v_u_253 = p251.H[p250[2]]
		local v_u_254 = p250[3]
		local v_u_255 = p251.K[p250[4]]
		return function(p256)
			-- upvalues: (copy) v_u_252, (copy) v_u_253, (copy) v_u_254, (copy) v_u_255
			p256[v_u_252] = v_u_253(p256[v_u_254], v_u_255)
			return nil
		end
	end
})