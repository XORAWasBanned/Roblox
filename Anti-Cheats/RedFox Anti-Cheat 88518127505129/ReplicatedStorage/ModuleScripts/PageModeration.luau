-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.PageModeration
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local Moderation = HDAdminMain.gui.MainFrame.Pages.Moderation
local BuyFrame, _ = HDAdminMain.warnings.BuyFrame, HDAdminMain.warnings.UnBan
local t2 = {
    ranks = Moderation.Ranks,
    serverRanks = Moderation["Server Ranks"],
    banland = Moderation.Banland
}
local t3 = {
    rankTitle = t2.ranks.TemplateRankTitle,
    rankItem = t2.ranks.TemplateRankItem,
    space = t2.ranks.TemplateSpace,
    admin = t2.serverRanks.TemplateAdmin,
    ban = t2.banland.TemplateBan,
    banTitle = t2.banland.TemplateTitle
}
local t4 = {
    {
        "friends",
        HDAdminMain.ownerName .. "'s Friends",
        "For friends of the Owner"
    },
    { "freeadmin", "Free Admin", "For everyone" },
    { "vipserverowner", "VIP Server Owner", "For VIP Server owners" },
    { "vipserverplayer", "VIP Server Player", "For VIP Server players" }
}
local t1 = {}

function t1.SetupRanks(_) -- line: 37
    -- upvalues: t1 (copy)
    t1:CreateRanks()
end

function t1.CreateRanks(_) -- line: 44
    -- upvalues: HDAdminMain (copy), BuyFrame (copy), t2 (copy), t3 (copy), t4 (copy)
    coroutine.wrap(function() -- line: 45
        -- upvalues: HDAdminMain (copy), BuyFrame (copy), t2 (copy), t3 (copy), t4 (copy)
        local v1 = HDAdminMain.signals.RetrieveRanksInfo:InvokeServer()
        local PermRanks, Ranks, Permissions = v1.PermRanks, v1.Ranks, v1.Permissions
        local t5 = {}
        local t6 = {}

        for _, v2 in pairs(Ranks) do
            table.insert(t6, 1, {
                v2[1],
                v2[2],
                {}
            })
        end

        for v3, v4 in pairs(t6) do
            t5[v4[1]] = v3
        end

        for v5, v6 in pairs(Permissions) do
            if v5 == "owner" and t5[5] then
                table.insert(t6[t5[5]][3], {
                    HDAdminMain.ownerName,
                    "Owner",
                    HDAdminMain:GetModule("cf"):GetUserImage(HDAdminMain.ownerId)
                })
            elseif v5 == "specificusers" then
                for v8, v9 in pairs(v6) do
                    if #v8 > 1 then
                        local v10 = t6[t5[v9]]
                        local t9 = {
                            v8,
                            "Specific User",
                            HDAdminMain:GetModule("cf"):GetUserImage(HDAdminMain:GetModule("cf"):GetUserId(v8))
                        }

                        table.insert(v10[3], t9)
                    end
                end

                for _, v12 in pairs(PermRanks) do
                    if not v12.RemoveRank then
                        local v13 = t6[t5[v12.Rank]]

                        if v13 then
                            local t10 = {
                                HDAdminMain:GetModule("cf"):GetName(v12.UserId),
                                "PermRank",
                                HDAdminMain:GetModule("cf"):GetUserImage(v12.UserId),
                                v12
                            }

                            table.insert(v13[3], t10)
                        end
                    end
                end
            elseif v5 == "assets" then
                for v15, v16 in pairs(v6) do
                    local v17 = t6[t5[v16.Rank]]

                    if v17 then
                        local t11 = {
                            v16.Name,
                            "Asset",
                            HDAdminMain:GetModule("cf"):GetAssetImage(v15),
                            tonumber(v15),
                            v16.PriceInRobux
                        }

                        table.insert(v17[3], t11)
                    end
                end
            elseif v5 == "groups" then
                for v19, v20 in pairs(v6) do
                    for v21, v22 in pairs(v20.Roles) do
                        if v22.Rank then
                            local v23 = t6[t5[v22.Rank]]

                            if v23 then
                                local t12 = {
                                    v20.Name .. " | " .. v21,
                                    "Group",
                                    v20.EmblemUrl,
                                    (tonumber(v19))
                                }

                                table.insert(v23[3], t12)
                            end
                        end
                    end
                end
            elseif t4[v5] then
                local v25 = t4[v5]
                local v26 = Permissions[v25[1]]

                if v26 > 0 then
                    local v27 = t6[t5[v26]]

                    if v27 then
                        local t13 = {
                            v25[2],
                            v25[3],
                            string.upper((string.sub(v25[1], 1, 1)))
                        }

                        table.insert(v27[3], t13)
                    end
                end
            end
        end

        local v32 = HDAdminMain.pdata.Rank >= (HDAdminMain.commandRanks.permrank or 4)

        HDAdminMain:GetModule("cf"):ClearPage(t2.ranks)

        local n1 = 0

        for _, v33 in pairs(t6) do
            local v34 = v33[1]
            local v35 = v33[2]
            local v36 = v33[3]

            n1 += 1

            local clone = t3.rankTitle:Clone()

            clone.Name = "Label" .. n1
            clone.RankIdFrame.TextLabel.Text = v34
            clone.RankName.Text = v35
            clone.Visible = true
            clone.Parent = t2.ranks

            local v37 = n1

            for _, v38 in pairs(v36) do
                v37 += 1
                n1 = v37

                local v39 = v38[1]
                local v40 = v38[2]
                local v41 = v38[3]
                local clone = t3.rankItem:Clone()

                clone.Name = "Label" .. v37
                clone.ItemTitle.Text = v39
                clone.ItemDesc.Text = v40

                if #tostring(v41) == 1 then
                    clone.ItemIcon.Text = v41
                    clone.ItemIcon.Visible = true
                    clone.ItemImage.Visible = false
                else
                    if tonumber(v41) then
                        v41 = "rbxassetid://" .. v41
                    end

                    clone.ItemImage.Image = tostring(v41)
                end

                clone.Unlock.Visible = false
                clone.ViewMore.Visible = false

                local n2 = 0.7

                if v40 == "Gamepass" or v40 == "Asset" then
                    local v42 = v38[4]
                    local v43 = v38[5]

                    clone.ItemImage.BackgroundTransparency = 1
                    clone.Unlock.Visible = true
                    n2 = 0.4
                    clone.Unlock.MouseButton1Down:Connect(function() -- line: 173
                        -- upvalues: v35 (copy), v39 (copy), v40 (copy), v41 (ref), v42 (copy), v43 (copy), HDAdminMain (copy), BuyFrame (copy)
                        BuyFrame.ProductName.Text = v39
                        BuyFrame.ProductImage.Image = v41
                        BuyFrame.PurchaseToUnlock.TextLabel.Text = v35
                        BuyFrame.InGame.TextLabel.Text = HDAdminMain.gameName
                        BuyFrame.MainButton.Price.Text = (v43 or 0) .. " "
                        BuyFrame.MainButton.ProductId.Value = v42
                        BuyFrame.MainButton.ProductType.Value = v40
                        HDAdminMain:GetModule("cf"):ShowWarning("BuyFrame")
                    end)
                elseif v40 == "PermRank" then
                    local v44 = v38[4]

                    if v32 then
                        local ViewMore = clone.ViewMore

                        ViewMore.Visible = true
                        ViewMore.MouseButton1Down:Connect(function() -- line: 189
                            -- upvalues: v39 (copy), v44 (copy), HDAdminMain (copy)
                            HDAdminMain:GetModule("cf"):ShowPermRankedUser({
                                v39,
                                v44.UserId,
                                v44.RankedBy
                            })
                        end)
                    end

                    n2 = 0.6
                end

                clone.ItemTitle.Size = UDim2.new(n2, 0, clone.ItemTitle.Size.Y.Scale, 0)
                clone.ItemDesc.Size = UDim2.new(n2, 0, clone.ItemDesc.Size.Y.Scale, 0)
                clone.Visible = true
                clone.Parent = t2.ranks
            end
        end

        if n1 >= 2 then
            for _ = 1, 2 do
                local Label1 = t2.ranks.Label1
                local v45 = t2.ranks["Label" .. n1]

                t2.ranks.CanvasSize = UDim2.new(0, 0, 0, v45.AbsolutePosition.Y + v45.AbsoluteSize.Y - Label1.AbsolutePosition.Y)
            end
        end
    end)()
end

function t1.CreateServerRanks(_) -- line: 219
    -- upvalues: HDAdminMain (copy), t2 (copy), t3 (copy)
    coroutine.wrap(function() -- line: 220
        -- upvalues: HDAdminMain (copy), t2 (copy), t3 (copy)
        local v46 = HDAdminMain.signals.RetrieveServerRanks:InvokeServer()
        local t14 = {}
        local t15 = {}

        for _, v47 in pairs(HDAdminMain.settings.Ranks) do
            table.insert(t15, 1, {
                v47[1],
                v47[2],
                {}
            })
        end

        for v48, v49 in pairs(t15) do
            t14[v49[1]] = v48
        end

        for _, v50 in pairs(v46) do
            local Player, RankId, RankType = v50.Player, v50.RankId, v50.RankType
            local v51 = t15[t14[RankId]]

            if v51 then
                table.insert(v51[3], {
                    Player,
                    RankType
                })
            end
        end

        for _, v53 in pairs(t15) do
            local v54 = v53[3]

            table.sort(v54, function(p4, p5) -- line: 251
                return p4[2] < p5[2]
            end)
        end

        HDAdminMain:GetModule("cf"):ClearPage(t2.serverRanks)

        local t18 = {}

        for v55, v56 in pairs(HDAdminMain.rankTypes) do
            t18[v56] = v55
        end

        local n3 = 0

        for _, v57 in pairs(t15) do
            local _ = v57[1]
            local v58 = v57[2]
            local v59 = v57[3]
            local v60 = n3

            for _, v61 in pairs(v59) do
                v60 += 1
                n3 = v60

                local v62 = v61[1]
                local v63 = t18[v61[2]]
                local clone = t3.admin:Clone()

                clone.Name = "Label" .. v60
                clone.PlrName.Text = v62.Name
                clone.PlrRank.Text = v58 .. " (" .. v63 .. ")"
                clone.PlayerImage.Image = HDAdminMain:GetModule("cf"):GetUserImage(v62.UserId)
                clone.BackgroundColor3 = HDAdminMain:GetModule("cf"):GetLabelBackgroundColor(v60)
                clone.Visible = true
                clone.Parent = t2.serverRanks
            end
        end

        t2.serverRanks.CanvasSize = UDim2.new(0, 0, 0, n3 * t3.admin.AbsoluteSize.Y)
    end)()
end

local v64 = true

function t1.CreateBanland(_) -- line: 293
    -- upvalues: HDAdminMain (copy), t2 (copy), t3 (copy), v64 (ref)
    coroutine.wrap(function() -- line: 294
        -- upvalues: HDAdminMain (copy), t2 (copy), t3 (copy), v64 (ref)
        if not v64 then
            return
        end

        v64 = false

        local v65

        if HDAdminMain.pdata.Rank < HDAdminMain.settings.ViewBanland then
            HDAdminMain:GetModule("cf"):ClearPage(t2.banland)

            local clone = t3.banTitle:Clone()

            clone.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
            clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            clone.TextLabel.Text = "Must be rank '" .. HDAdminMain:GetModule("cf"):GetRankName(HDAdminMain.settings.ViewBanland) .. "' or higher to view the Banland"
            clone.Name = "TitleLabel"
            clone.Visible = true
            v65 = 0
            clone.Parent = t2.banland
        else
            local v66 = HDAdminMain.signals.RetrieveBanland:InvokeServer()
            local v67 = HDAdminMain.pdata.Rank >= (HDAdminMain.commandRanks.directban or 4)

            HDAdminMain:GetModule("cf"):ClearPage(t2.banland)

            local t19 = {
                "Current Server",
                "All Servers"
            }
            local n4 = 0

            v65 = 0

            for v68, v69 in pairs(v66) do
                if #v69 > 0 then
                    local clone = t3.banTitle:Clone()

                    clone.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
                    clone.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    clone.TextLabel.Text = t19[v68]
                    clone.Name = "TitleLabel"
                    n4 += t3.banTitle.AbsoluteSize.Y
                    clone.Visible = true
                    clone.Parent = t2.banland
                end

                for v71, v72 in pairs(v69) do
                    local UserId = v72.UserId

                    if UserId > 0 then
                        n4 += t3.ban.AbsoluteSize.Y

                        local SettingsBan = v72.SettingsBan
                        local clone = t3.ban:Clone()

                        clone.Name = "BanLabel"
                        clone.PlrName.Text = HDAdminMain:GetModule("cf"):GetName(UserId)

                        local BanTime = v72.BanTime
                        local v73 = if tonumber(BanTime) then HDAdminMain:GetModule("cf"):GetBanDateString(os.date("*t", BanTime)) elseif SettingsBan then "Auto Settings Ban" else "Infinite"

                        clone.BanLength.Text = v73
                        clone.PlayerImage.Image = HDAdminMain:GetModule("cf"):GetUserImage(UserId)
                        clone.BackgroundColor3 = HDAdminMain:GetModule("cf"):GetLabelBackgroundColor(v71)

                        local ViewMore = clone.ViewMore

                        if not v67 or SettingsBan then
                            ViewMore.Visible = false
                        else
                            ViewMore.Visible = true
                            ViewMore.MouseButton1Down:Connect(function() -- line: 361
                                -- upvalues: v72 (copy), UserId (copy), clone (copy), HDAdminMain (copy)
                                HDAdminMain:GetModule("cf"):ShowBannedUser({
                                    clone.PlrName.Text,
                                    UserId,
                                    v72.Reason,
                                    v72.BannedBy
                                })
                            end)
                        end

                        clone.Visible = true
                        clone.Parent = t2.banland
                    end
                end

                v65 = n4
            end
        end

        t2.banland.CanvasSize = UDim2.new(0, 0, 0, v65)
        v64 = true
    end)()
end

function t1.UpdatePages(_) -- line: 384
    -- upvalues: t1 (copy)
    t1:CreateServerRanks()
    t1:CreateBanland()
    t1:CreateRanks()
end

spawn(function() -- line: 393
    -- upvalues: t1 (copy), HDAdminMain (copy), Moderation (copy)
    while wait(20) do
        if Moderation.Visible and HDAdminMain.gui.MainFrame.Visible then
            t1:UpdatePages()
        end
    end
end)

return t1
