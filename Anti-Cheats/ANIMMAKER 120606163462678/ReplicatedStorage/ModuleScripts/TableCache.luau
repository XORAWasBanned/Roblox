-- Path: ReplicatedStorage.Game.Client.Runtime.TableCache
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = nil
		local v_u_3 = {}
		local v_u_4 = {}
		local v_u_5 = {}
		for v_u_6, v7 in p_u_1.tables do
			if type(v7) ~= "table" or getmetatable(v7) ~= nil then
				continue
			end
			local v22 = {
				["__index"] = function(_, p8) -- name: __index
					-- upvalues: (ref) v_u_2, (copy) v_u_6, (copy) p_u_1
					local v9 = v_u_2
					if not v9 then
						local v10 = "read %*.%*"
						local v11 = v_u_6
						local v12
						if type(p8) == "string" then
							v12 = p8:sub(1, 40)
						else
							v12 = ("<%*>"):format((typeof(p8)))
						end
						v9 = v10:format(v11, v12)
					end
					v_u_2 = v9
					if p_u_1.urgent then
						local v13 = p_u_1.urgent
						pcall(v13)
					end
					return nil
				end,
				["__newindex"] = function(p14, p15, p16) -- name: __newindex
					-- upvalues: (ref) v_u_2, (copy) v_u_6, (copy) p_u_1
					local v17 = v_u_2
					if not v17 then
						local v18 = "wrote %*.%*"
						local v19 = v_u_6
						local v20
						if type(p15) == "string" then
							v20 = p15:sub(1, 40)
						else
							v20 = ("<%*>"):format((typeof(p15)))
						end
						v17 = v18:format(v19, v20)
					end
					v_u_2 = v17
					if p_u_1.urgent then
						local v21 = p_u_1.urgent
						pcall(v21)
					end
					rawset(p14, p15, p16)
				end
			}
			local v23 = setmetatable
			if not pcall(v23, v7, v22) then
				continue
			end
			table.insert(v_u_3, v7)
			v_u_4[v7] = v22
			v_u_5[v7] = v_u_6
		end
		return table.freeze({
			["Take"] = function() -- name: Take
				-- upvalues: (copy) v_u_3, (copy) v_u_4, (ref) v_u_2, (copy) v_u_5
				for _, v24 in v_u_3 do
					local v25 = getmetatable(v24)
					local v26 = v_u_4[v24]
					if rawequal(v25, v26) then
						continue
					end
					v_u_2 = v_u_2 or ("trap gone from %*"):format(v_u_5[v24])
				end
				local v27 = v_u_2
				v_u_2 = nil
				return v27
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (copy) v_u_3
				for _, v28 in v_u_3 do
					local v29 = setmetatable
					pcall(v29, v28, nil)
				end
				local v30 = v_u_3
				table.clear(v30)
			end
		})
	end
})