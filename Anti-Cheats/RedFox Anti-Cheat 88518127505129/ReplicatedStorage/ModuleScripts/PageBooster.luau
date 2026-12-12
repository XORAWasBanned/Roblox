-- Path: ReplicatedStorage.HDAdminHDClient.Modules.GUIs.PageBooster
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain
local t1 = {}
local Banner = HDAdminMain.gui.MainFrame.Pages.Boost.Buy.Banner
local Buttons = Banner.Buttons
local Unlock, Unlocked = Buttons.Unlock, Buttons.Unlocked
local TextLabel = Unlock.TextLabel
local Discount = Banner.Fade.Discount
local Counter = Discount.Counter
local Discount2 = Unlock.Discount
local v1 = false
local result
local v2 = true

local function getOfferStartTime(p1) -- line: 61
    -- upvalues: HDAdminMain (copy), result (ref)
    local function v3() -- line: 62
        -- upvalues: p1 (copy), HDAdminMain (copy)
        return HDAdminMain.signals.RetrieveOfferStartTime:InvokeServer(p1)
    end

    local ok, result2 = pcall(v3)

    if not ok then
        return nil
    end

    result = result2

    return result2
end

function t1.UpdateBoostStatus(_, p3) -- line: 71
    -- upvalues: HDAdminMain (copy)
    HDAdminMain:GetModule("ChatHandler"):DecideWelcomePrompt(p3)
end

function t1.OfferOnClose(_) -- line: 75
    -- upvalues: t1 (copy), result (ref), v2 (ref)
    if result ~= nil or not v2 then
        return
    end

    v2 = false
    t1:CheckOffer(false, true)
    task.delay(0.2, function() -- line: 79
        -- upvalues: v2 (ref)
        v2 = true
    end)
end

function t1.CheckOffer(_, p6, p7) -- line: 84
    -- upvalues: HDAdminMain (copy), Unlocked (copy), TextLabel (copy), Discount (copy), Counter (copy), Discount2 (copy), v1 (ref), result (ref)
    local v4 = false

    local function v5() -- line: 62
        -- upvalues: v4 (copy), HDAdminMain (copy)
        return HDAdminMain.signals.RetrieveOfferStartTime:InvokeServer(v4)
    end

    local ok, result2 = pcall(v5)

    if ok then
        result = result2
    else
        result2 = nil
    end

    local v6 = result2 or 0
    local v7

    local function updatePage() -- line: 87
        -- upvalues: v6 (ref), v7 (ref), Unlocked (copy), TextLabel (copy), Discount (copy), Counter (copy), Discount2 (copy), v1 (ref)
        local v8 = os.time()
        local v9 = v6 + 900 - v8

        v7 = v8 - v6 <= 900 and not Unlocked.Visible
        Discount.Visible = v7
        Discount2.Visible = v7
        TextLabel.Text = v7 and 479 or 599

        if v7 and not v1 then
            task.spawn(function() -- line: 95
                -- upvalues: v9 (copy), Unlocked (copy), TextLabel (copy), Discount (copy), Counter (copy), Discount2 (copy), v1 (ref)
                v1 = true

                for i = v9, 0, -1 do
                    Counter.Text = "<b>" .. string.format("%02i:%02i", math.floor(i / 60), i % 60) .. "</b>"

                    if Unlocked.Visible then
                        break
                    end

                    task.wait(1)
                end

                Discount.Visible = false
                Discount2.Visible = false
                TextLabel.Text = 599
            end)
        end
    end

    updatePage()

    local v12 = if Unlocked.Visible then nil
        elseif p6 == true and (v7 or v6 == 0) then "Get 20% off more commands. Click to view."
        elseif p6 == false and (v7 or v6 == 0 or p7 == true) then "Get 20% off Chat Commands. Click to view."
        elseif p7 == true or typeof(p6) == "boolean" then "Unlock bonus Chat Commands. Click to view."
        else nil

    if v12 then
        HDAdminMain:GetModule("Notices"):Notice("Notice", "System", v12, {
            "CallFunctionSpecialOnClick",
            function() -- line: 137
                -- upvalues: v6 (ref), updatePage (copy), HDAdminMain (copy), result (ref)
                local v13 = true

                local function v14() -- line: 62
                    -- upvalues: v13 (copy), HDAdminMain (copy)
                    return HDAdminMain.signals.RetrieveOfferStartTime:InvokeServer(v13)
                end

                local ok, result2 = pcall(v14)

                if ok then
                    result = result2
                else
                    result2 = nil
                end

                v6 = result2
                updatePage()
                HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Boost", "Buy", nil, nil, nil, true)
            end
        })
    end
end

local function updateBuyVisible(p8) -- line: 144
    -- upvalues: HDAdminMain (copy), t1 (copy), Unlock (copy), Unlocked (copy)
    local v15 = p8 or HDAdminMain.modules.cf:HasBooster()

    Unlock.Visible = not v15
    Unlocked.Visible = v15

    local ChatHandler = HDAdminMain:GetModule("ChatHandler")

    if v15 then
        ChatHandler:GenerateChatCommands()
    end

    if p8 then
        t1:UpdateBoostStatus(v15)
    end
end

task.defer(updateBuyVisible)
task.defer(t1.UpdateBoostStatus)
task.defer(t1.CheckOffer)
Unlock.MouseButton1Down:Connect(function() -- line: 159
    -- upvalues: HDAdminMain (copy)
    HDAdminMain.modules.cf:PromptGamepass(HDAdminMain.player, "Booster")
end)
HDAdminMain.marketplaceService.PromptGamePassPurchaseFinished:Connect(function(p9, p10, p11) -- line: 162
    -- upvalues: HDAdminMain (copy), t1 (copy), Unlock (copy), Unlocked (copy)
    if p9 ~= HDAdminMain.player or p10 ~= HDAdminMain.products.Booster and p10 ~= HDAdminMain.products.Donor or not p11 then
        return
    end

    Unlock.Visible = false
    Unlocked.Visible = true
    HDAdminMain:GetModule("ChatHandler"):GenerateChatCommands()
    t1:UpdateBoostStatus(true)
end)
HDAdminMain.marketplaceService.PromptBulkPurchaseFinished:Connect(function(p12, p13, p14) -- line: 167
    -- upvalues: HDAdminMain (copy), t1 (copy), Unlock (copy), Unlocked (copy)
    if p12 == HDAdminMain.player and p13 == Enum.MarketplaceBulkPurchasePromptStatus.Completed then
        local v16 = tostring(HDAdminMain.accessories.Booster)
        local v17 = tostring(HDAdminMain.accessories.Booster2)
        local Items = p14.Items
        local v18 = false

        if Items then
            for _, v19 in pairs(Items) do
                v18 = tostring(v19.id)

                if (v18 == v16 or v18 == v17) and v19.status == Enum.MarketplaceItemPurchaseStatus.Success then
                    break
                end

                v18 = false
            end
        end

        if not v18 then
            return
        end

        Unlock.Visible = false
        Unlocked.Visible = true
        HDAdminMain:GetModule("ChatHandler"):GenerateChatCommands()
        t1:UpdateBoostStatus(true)
        HDAdminMain.signals.BulkPurchaseFinished:FireServer(v18)
        HDAdminMain:GetModule("Notices"):Notice("Notice", "System", "Successfully purchased Chat Command! Click to use.", {
            "OpenCommands",
            "Booster"
        })
    end
end)

local TextButton = Buttons.View.TextButton

function t1.ShowBoostCommands(_) -- line: 193
    -- upvalues: HDAdminMain (copy)
    HDAdminMain:GetModule("GUIs"):ShowSpecificPage("Commands", "Commands", "Boost", "Buy")
    HDAdminMain:GetModule("PageCommands"):SetSearchText("Booster")
end

TextButton.MouseButton1Down:Connect(function() -- line: 197
    -- upvalues: t1 (copy)
    t1:ShowBoostCommands()
end)

return t1
