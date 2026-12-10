-- Path: ReplicatedStorage.Game.Client.Runtime.WorldScan
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = 0
		local v13 = {
			["Make"] = function() -- name: Make
				-- upvalues: (ref) v_u_2, (copy) p_u_1
				v_u_2 = v_u_2 + 1
				local v3 = Instance.new("Folder")
				v3.Name = p_u_1.name(p_u_1.seed .. v_u_2)
				return v3
			end,
			["Put"] = function(p4) -- name: Put
				-- upvalues: (copy) p_u_1
				p4.Parent = p_u_1.root
			end,
			["Remove"] = function(p5) -- name: Remove
				p5:Destroy()
			end,
			["Rescan"] = function() -- name: Rescan
				-- upvalues: (copy) p_u_1
				local v6 = {}
				for _, v7 in p_u_1.root:GetChildren() do
					table.insert(v6, v7)
					if v7:IsA("Model") and v7:FindFirstChildWhichIsA("Humanoid") then
						for _, v8 in v7:GetDescendants() do
							table.insert(v6, v8)
						end
					end
					if not v7:IsA("Folder") then
						continue
					end
					for _, v9 in v7:GetChildren() do
						if not (v9:IsA("Model") and v9:FindFirstChildWhichIsA("Humanoid")) then
							continue
						end
						for _, v10 in v9:GetDescendants() do
							table.insert(v6, v10)
						end
					end
				end
				local v11 = p_u_1.gui
				if v11 then
					for _, v12 in v11:GetDescendants() do
						table.insert(v6, v12)
					end
				end
				return v6
			end
		}
		return table.freeze(v13)
	end
})