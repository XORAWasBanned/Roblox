-- Script Path: Nil parented
-- Took 0.23s to decompile.
-- Executor: Delta (1.0.717.982)

-- https://lua.expert/
(function() --[[ Line: 1 ]]
    local _, _2, _3 = 1, (function() --[[ Line: 2 ]]
        return setmetatable({}, {
            __call = function(...) --[[ __call | Line: 3 ]]
                return 1
            end
        })((function() --[[ Line: 3 ]]
            game:GetService("UserInputService")
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local ContentProvider = game:GetService("ContentProvider")
            local HttpService = game:GetService("HttpService")
            local LogService = game:GetService("LogService")
            local RunService = game:GetService("RunService")
            local Players = game:GetService("Players")
            game:GetService("Chat")
            script.Name = HttpService:GenerateGUID(false)
            script.Parent = nil
            local LocalPlayer = Players.LocalPlayer
            local v1 = false
            local function Detected(p1, p2) --[[ Detected | Line: 140 | Upvalues: v1 (ref), RunService (copy), ReplicatedStorage (copy) ]]
                if v1 or RunService:IsStudio() then
                    return
                end
                ReplicatedStorage.Remotes.MainRemoteEvent:FireServer("Detection", p1, p2)
                v1 = true
                task.wait(3)
                while true do

                end
            end
            local function WaitForAsset(p1, p2) --[[ WaitForAsset | Line: 150 | Upvalues: ContentProvider (copy), v1 (ref), RunService (copy), ReplicatedStorage (copy) ]]
                ContentProvider:GetAssetFetchStatusChangedSignal(p1):Connect(function() --[[ Line: 151 | Upvalues: ContentProvider (ref), p1 (copy), p2 (copy), v1 (ref), RunService (ref), ReplicatedStorage (ref) ]]
                    if ContentProvider:GetAssetFetchStatus(p1) == Enum.AssetFetchStatus.Success then
                        if v1 or RunService:IsStudio() then
                            return
                        end
                        ReplicatedStorage.Remotes.MainRemoteEvent:FireServer("Detection", p2, p1)
                        v1 = true
                        task.wait(3)
                        while true do

                        end
                    end
                end)
                task.spawn(function() --[[ Line: 159 | Upvalues: ContentProvider (ref), p1 (copy), p2 (copy), v1 (ref), RunService (ref), ReplicatedStorage (ref) ]]
                    repeat
                        local v12 = ContentProvider:GetAssetFetchStatus(p1)
                        task.wait(20)
                    until v12 == Enum.AssetFetchStatus.Success
                    if v1 or RunService:IsStudio() then
                        return
                    end
                    ReplicatedStorage.Remotes.MainRemoteEvent:FireServer("Detection", p2, p1)
                    v1 = true
                    task.wait(3)
                    while true do

                    end
                end)
            end
            for v2, v3 in {
                ["Infinite Yield"] = { "3523243755", "1352543873", "10055842438", "1204397029" },
                ["fraud.lol"] = { "9090739505", "8180989234", "8180999986", "17334881029" },
                MTXClient = { "103014536873025" },
                Hub = { "4483345998" },
                Dex = {
                    "472636337",
                    "1513966937",
                    "472635774",
                    "476354004",
                    "475456048",
                    "472635937",
                    "483437370",
                    "493608750",
                    "6511490623",
                    "5448127505",
                    "5054663650"
                },
                FinityUILibr = { "967852042", "1316045217", "4613607014", "2500573769" },
                VenyxUILibr = { "5012538583", "4608020054", "5028857084", "4595286933", "5012534273", "4641149554", "5028857472" },
                KavoUILibrary = { "3926309567", "3926305904" },
                MaterialLua = { "5554237731", "5554236805" },
                Neverlose = { "7999984136", "4996891970", "6031154871", "5012538259", "6034818372" },
                DiscordUI = { "6035047409", "6035067836", "4031889928" },
                ["Azure Modded"] = { "4918373417", "6885856475", "5553946656" },
                AirHub = { "7657867786", "6238537240" },
                Blazed = { "9754130783", "15115954522" },
                Unsorted = { "6023426923" },
                Astral = { "6282522798", "12977615774", "9619665977" },
                Hydroxide = { "4907153996", "4666593447", "4800244808", "4229796123", "4623529748", "4229882828", "4229794828" },
                ["Mobile Executors"] = {
                    "14806198159",
                    "14806221310",
                    "14806229032",
                    "14806239733",
                    "14806252030",
                    "11559270573",
                    "13363121645",
                    "11558444554",
                    "12730597972",
                    "13462268450",
                    "13462270380",
                    "13462271348",
                    "13462269327",
                    "13569242972",
                    "13365407660"
                },
                Lunar = { "14684562507", "14684563800", "14684557999", "14684560169" },
                Nyula = { "7265208537" },
                ["osiris.cool"] = { "6031251516", "14248403322", "6031075931", "11419714821" },
                ["FPS Gui"] = { "2832171824" },
                ZincHub = { "10955010523", "10259890025" },
                ["Universal Aimbot"] = { "9087103499", "9147554930" },
                ["Trip Hub"] = { "13721379802" },
                SystemBroker = { "159991693" },
                ["Animation Grabber"] = { "4492172626" },
                FEFlip = { "505845268" },
                ["Audio Logger"] = { "01997056190" },
                ["Wall Walker"] = { "2798177521" },
                ["Simple Spy"] = { "5597086202", "5597108117", "6065821980", "4640035470", "4640035290", "6065821086", "6065821596", "6065775281" },
                JanLibrary = { "3570695787", "4155801252", "2592362371" },
                RayfieldUILibrary = { "10137941941", "11036884234", "11415645739" },
                ["juju.lol"] = { "17819434984", "13966897785", "15453122383", "15453092054" }
            } do
                for v4, v5 in v3 do
                    WaitForAsset(v5, v2)
                end
            end
            LogService.MessageOut:Connect(function(p1, p2) --[[ Line: 175 | Upvalues: v1 (ref), RunService (copy), ReplicatedStorage (copy) ]]
                if string.find(p1, "CoreGui.Execution") and not v1 then
                    if RunService:IsStudio() then
                        return
                    end
                    ReplicatedStorage.Remotes.MainRemoteEvent:FireServer("Detection", "Execution Error", p1)
                    v1 = true
                    task.wait(3)
                    while true do

                    end
                end
            end)
        end)())
    end)(), 1
end)()
local function _() --[[ Unreferenced function ]]
    return 1
end
local function _() --[[ Unreferenced function ]] end
