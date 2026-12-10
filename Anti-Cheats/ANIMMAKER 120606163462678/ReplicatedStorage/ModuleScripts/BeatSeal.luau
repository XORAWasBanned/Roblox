-- Path: ReplicatedStorage.Game.Codec.BeatSeal
return table.freeze({
	["Seal"] = function(p1, p2, p3) -- name: Seal
		local v4 = ("lf-seal-2026|sum|%*|%*"):format(p2, p1)
		local v5 = 7
		for v6 = 1, #v4 do
			v5 = (v5 * 131 + string.byte(v4, v6)) % 1000000007
		end
		local v7 = v5 + 1
		for v8 = 1, #p3 do
			v7 = (v7 * 131 + string.byte(p3, v8)) % 1000000007
		end
		local v9 = bit32.rshift(v7, 24)
		local v10 = bit32.band(v9, 255)
		local v11 = bit32.rshift(v7, 16)
		local v12 = bit32.band(v11, 255)
		local v13 = bit32.rshift(v7, 8)
		local v14 = bit32.band(v13, 255)
		local v15 = bit32.band(v7, 255)
		local v16 = string.char(v10, v12, v14, v15) .. p3
		local v17 = ("lf-seal-2026|key|%*|%*"):format(p2, p1)
		local v18 = 7
		for v19 = 1, #v17 do
			v18 = (v18 * 131 + string.byte(v17, v19)) % 1000000007
		end
		local v_u_20 = (v18 + 1) % 4294967296
		local function v31()
			-- upvalues: (ref) v_u_20
			local v21 = v_u_20
			local v22 = v_u_20
			local v23 = bit32.lshift(v22, 13)
			v_u_20 = bit32.bxor(v21, v23)
			local v24 = v_u_20
			local v25 = v_u_20
			local v26 = bit32.rshift(v25, 17)
			v_u_20 = bit32.bxor(v24, v26)
			local v27 = v_u_20
			local v28 = v_u_20
			local v29 = bit32.lshift(v28, 5)
			v_u_20 = bit32.bxor(v27, v29)
			local v30 = v_u_20
			return bit32.band(v30, 255)
		end
		local v32 = #v16
		local v33 = table.create(v32)
		for v34 = 1, #v16 do
			local v35 = string.format
			local v36 = string.byte(v16, v34)
			v33[v34] = v35("%02x", (bit32.bxor(v36, v31())))
		end
		return table.concat(v33)
	end,
	["Open"] = function(p37, p38, p39, p40) -- name: Open
		if type(p39) == "string" and (#p39 >= 8 and (#p39 % 2 == 0 and p40 >= #p39)) then
			if string.find(p39, "[^0-9a-f]") then
				return nil
			else
				local v41 = ("lf-seal-2026|key|%*|%*"):format(p38, p37)
				local v42 = 7
				for v43 = 1, #v41 do
					v42 = (v42 * 131 + string.byte(v41, v43)) % 1000000007
				end
				local v_u_44 = (v42 + 1) % 4294967296
				local function v55()
					-- upvalues: (ref) v_u_44
					local v45 = v_u_44
					local v46 = v_u_44
					local v47 = bit32.lshift(v46, 13)
					v_u_44 = bit32.bxor(v45, v47)
					local v48 = v_u_44
					local v49 = v_u_44
					local v50 = bit32.rshift(v49, 17)
					v_u_44 = bit32.bxor(v48, v50)
					local v51 = v_u_44
					local v52 = v_u_44
					local v53 = bit32.lshift(v52, 5)
					v_u_44 = bit32.bxor(v51, v53)
					local v54 = v_u_44
					return bit32.band(v54, 255)
				end
				local v56 = #p39 // 2
				local v57 = table.create(v56)
				for v58 = 1, #p39, 2 do
					local v59 = (v58 + 1) // 2
					local v60 = v58 + 1
					local v61 = string.sub(p39, v58, v60)
					local v62 = tonumber(v61, 16)
					local v63 = bit32.bxor(v62, v55())
					v57[v59] = string.char(v63)
				end
				local v64 = table.concat(v57)
				local v65, v66, v67, v68 = string.byte(v64, 1, 4)
				local v69 = string.sub(v64, 5)
				local v70 = ("lf-seal-2026|sum|%*|%*"):format(p38, p37)
				local v71 = 7
				for v72 = 1, #v70 do
					v71 = (v71 * 131 + string.byte(v70, v72)) % 1000000007
				end
				local v73 = v71 + 1
				for v74 = 1, #v69 do
					v73 = (v73 * 131 + string.byte(v69, v74)) % 1000000007
				end
				if v73 == ((v65 * 256 + v66) * 256 + v67) * 256 + v68 then
					return v69
				else
					return nil
				end
			end
		else
			return nil
		end
	end
})