-- Path: ReplicatedStorage.Game.Codec.PackNoise
local v_u_1 = {}
local v_u_2 = bit32.band
local v_u_3 = bit32.bxor
local v_u_4 = bit32.lrotate
local v_u_5 = buffer.readu32
local v_u_6 = buffer.writeu32
local v_u_7 = buffer.readu8
local v_u_8 = buffer.writeu8
local v_u_9 = table.create(16, 0)
local v_u_10 = table.create(16, 0)
local function v_u_16(p11, p12, p13, p14, p15) -- name: qr
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	p11[p12] = v_u_2(p11[p12] + p11[p13], 4294967295)
	p11[p15] = v_u_4(v_u_3(p11[p15], p11[p12]), 16)
	p11[p14] = v_u_2(p11[p14] + p11[p15], 4294967295)
	p11[p13] = v_u_4(v_u_3(p11[p13], p11[p14]), 12)
	p11[p12] = v_u_2(p11[p12] + p11[p13], 4294967295)
	p11[p15] = v_u_4(v_u_3(p11[p15], p11[p12]), 8)
	p11[p14] = v_u_2(p11[p14] + p11[p15], 4294967295)
	p11[p13] = v_u_4(v_u_3(p11[p13], p11[p14]), 7)
end
local function v_u_35(p17, p18, p19, p20, p21, p22) -- name: core
	-- upvalues: (copy) v_u_9, (copy) v_u_2, (copy) v_u_10, (copy) v_u_16
	local v23 = v_u_9
	local v24 = v_u_9
	local v25 = v_u_9
	v_u_9[1] = 1634760805
	v23[2] = 857760878
	v24[3] = 2036477234
	v25[4] = 1797285236
	v_u_9[5] = p17[1]
	v_u_9[6] = p17[2]
	v_u_9[7] = p17[3]
	v_u_9[8] = p17[4]
	v_u_9[9] = p17[5]
	v_u_9[10] = p17[6]
	v_u_9[11] = p17[7]
	v_u_9[12] = p17[8]
	local v26 = v_u_9
	local v27 = v_u_9
	local v28 = v_u_9
	local v29 = v_u_9
	local v30 = v_u_2(p18, 4294967295)
	local v31 = v_u_2(p19, 4294967295)
	local v32 = v_u_2(p20, 4294967295)
	local v33 = v_u_2(p21, 4294967295)
	v26[13] = v30
	v27[14] = v31
	v28[15] = v32
	v29[16] = v33
	v_u_10[1] = v_u_9[1]
	v_u_10[2] = v_u_9[2]
	v_u_10[3] = v_u_9[3]
	v_u_10[4] = v_u_9[4]
	v_u_10[5] = v_u_9[5]
	v_u_10[6] = v_u_9[6]
	v_u_10[7] = v_u_9[7]
	v_u_10[8] = v_u_9[8]
	v_u_10[9] = v_u_9[9]
	v_u_10[10] = v_u_9[10]
	v_u_10[11] = v_u_9[11]
	v_u_10[12] = v_u_9[12]
	v_u_10[13] = v_u_9[13]
	v_u_10[14] = v_u_9[14]
	v_u_10[15] = v_u_9[15]
	v_u_10[16] = v_u_9[16]
	for _ = 1, p22 // 2 do
		v_u_16(v_u_10, 1, 5, 9, 13)
		v_u_16(v_u_10, 2, 6, 10, 14)
		v_u_16(v_u_10, 3, 7, 11, 15)
		v_u_16(v_u_10, 4, 8, 12, 16)
		v_u_16(v_u_10, 1, 6, 11, 16)
		v_u_16(v_u_10, 2, 7, 12, 13)
		v_u_16(v_u_10, 3, 8, 9, 14)
		v_u_16(v_u_10, 4, 5, 10, 15)
	end
	for v34 = 1, 16 do
		v_u_10[v34] = v_u_2(v_u_10[v34] + v_u_9[v34], 4294967295)
	end
end
function v_u_1.Block(p36, p37, p38, p39, p40, p41) -- name: Block
	-- upvalues: (copy) v_u_35, (copy) v_u_10
	v_u_35(p36, p37, p38, p39, p40, p41)
	return table.clone(v_u_10)
end
function v_u_1.Key(p42, p43, p44) -- name: Key
	-- upvalues: (copy) v_u_5, (copy) v_u_35, (copy) v_u_10
	local v45 = v_u_5(p42, 0)
	local v46 = v_u_5(p42, 4)
	local v47 = v_u_5(p42, 8)
	local v48 = v_u_5(p42, 12)
	local v49 = p43 % 4294967296
	local v50 = p43 // 4294967296 % 4294967296
	local v51 = 7
	local v52 = {}
	for v53 = 1, #p44 do
		v51 = (v51 * 131 + string.byte(p44, v53)) % 2147483647
	end
	local v54 = 7
	for v55 = 1, #p44 do
		v54 = (v54 * 131 + string.byte(p44, v55)) % 2147483629
	end
	__set_list(v52, 1, {v45, v46, v47, v48, v49, v50, v51, v54})
	v_u_35(v52, 0, 1818635627, 0, 0, 8)
	return table.move(v_u_10, 1, 8, 1, (table.create(8)))
end
function v_u_1.Derive(p56, p57) -- name: Derive
	-- upvalues: (copy) v_u_35, (copy) v_u_10
	v_u_35(p56, p57, 1818635620, 0, 0, 8)
	return table.move(v_u_10, 1, 8, 1, (table.create(8)))
end
function v_u_1.Mark(p58) -- name: Mark
	-- upvalues: (copy) v_u_2
	return v_u_2(p58[1], 65535)
end
function v_u_1.Stream(p59, p60, p61, p62, p63, p64, p65) -- name: Stream
	-- upvalues: (copy) v_u_35, (copy) v_u_5, (copy) v_u_10, (copy) v_u_3, (copy) v_u_6, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8
	local v66 = 0
	while true do
		if p63 >= p64 then
			return
		end
		v_u_35(p59, v66, p60, p61, 1818635635, 8)
		for v67 = 1, 16 do
			if p63 + 4 > p64 then
				local v68 = v_u_10[v67]
				while p63 < p64 do
					v_u_8(p62, p63, (v_u_3(v_u_7(p62, p63), (v_u_2(v68, 255)))))
					v68 = bit32.rshift(v68, 8)
					p63 = p63 + 1
				end
				break
			end
			v_u_6(p62, p63, (v_u_3(v_u_5(p62, p63), v_u_10[v67])))
			p63 = p63 + 4
		end
		v66 = v66 + 1
		if not p65 or v66 % 64 ~= 0 then
			break
		end
		p65()
	end
end
function v_u_1.Sums(p69, p70, p71, p72, p73) -- name: Sums
	-- upvalues: (copy) v_u_7
	local v74 = p69[1] % 2147483647
	local v75 = p69[2] % 2147483629
	local v76 = p69[3] % 1000003 + 256
	local v77 = p69[4] % 1000003 + 256
	for v78 = p71, p72 - 1, 4096 do
		local v79 = v78 + 4096
		for v80 = v78, math.min(v79, p72) - 1 do
			local v81 = v_u_7(p70, v80)
			v74 = (v74 * v76 + v81) % 2147483647
			v75 = (v75 * v77 + v81) % 2147483629
		end
		if not p73 then
			break
		end
		p73()
	end
	return (v74 * v76 + (p72 - p71)) % 2147483647, (v75 * v77 + (p72 - p71)) % 2147483629
end
function v_u_1.Seal(p82, p83, p84, p85) -- name: Seal
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	local v86 = buffer.len(p85)
	local v87 = buffer.create(v86 + 8)
	buffer.copy(v87, 0, p85, 0, v86)
	v_u_1.Stream(p82, p83, p84, v87, 0, v86)
	local v88, v89 = v_u_1.Sums(p82, v87, 0, v86)
	v_u_6(v87, v86, v88)
	v_u_6(v87, v86 + 4, v89)
	return v87, v88, v89
end
function v_u_1.Open(p90, p91, p92, p93, p94) -- name: Open
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v95 = buffer.len(p93) - 8
	if v95 < 0 then
		return nil, 0, 0
	end
	local v96, v97 = v_u_1.Sums(p90, p93, 0, v95, p94)
	if v_u_5(p93, v95) ~= v96 or v_u_5(p93, v95 + 4) ~= v97 then
		return nil, 0, 0
	end
	local v98 = buffer.create(v95)
	buffer.copy(v98, 0, p93, 0, v95)
	v_u_1.Stream(p90, p91, p92, v98, 0, v95, p94)
	return v98, v96, v97
end
return table.freeze(v_u_1)