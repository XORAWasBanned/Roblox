-- Path: ReplicatedStorage.HDAdminHDClient.SharedModules.MainFramework.MainVariables
-- https://lua.expert

local HDAdminMain = _G.HDAdminMain

return {
    SetupMainVariables = function(_, p2) -- SetupMainVariables | line: 11
        -- upvalues: HDAdminMain (copy)
        HDAdminMain.hdAdminGroup = {
            Id = 4676369,
            Info = {}
        }
        HDAdminMain.hdAdminGroupInfo = {}
        HDAdminMain.settingsBanRecords = {}
        HDAdminMain.alphabet = {
            "a",
            "b",
            "c",
            "d",
            "e",
            "f",
            "g",
            "h",
            "i",
            "j",
            "k",
            "l",
            "m",
            "n",
            "o",
            "p",
            "q",
            "r",
            "s",
            "t",
            "u",
            "v",
            "w",
            "x",
            "y",
            "z"
        }
        HDAdminMain.UserIdsFromName = {}
        HDAdminMain.UsernamesFromUserId = {}
        HDAdminMain.validSettings = {
            "AppTheme",
            "NoticeSoundId",
            "NoticeVolume",
            "NoticePitch",
            "ErrorSoundId",
            "ErrorVolume",
            "ErrorPitch",
            "Alert2SoundId",
            "AlertVolume",
            "AlertPitch",
            "Prefix"
        }
        HDAdminMain.commandInfoToShowOnClient = {
            "Name",
            "Contributors",
            "Prefixes",
            "Rank",
            "Aliases",
            "UndoAliases",
            "Tags",
            "Description",
            "Args",
            "Loopable",
            "IsBooster",
            "IgnoreDisplay",
            "CanUndo",
            "Groups",
            "DisabledByOwner",
            "Override",
            "EmoteId",
            "SortRandomToTop"
        }
        HDAdminMain.productCooldown = 60
        HDAdminMain.products = {
            Booster = 1007884962,
            LaserEyes = 1007746205,
            Donor = 5745895
        }
        HDAdminMain.accessories = {
            Booster = 91265843061691,
            Booster2 = 78104307094868
        }
        HDAdminMain.materials = {
            "Plastic",
            "Wood",
            "Concrete",
            "CorrodedMetal",
            "DiamondPlate",
            "Foil",
            "Grass",
            "Ice",
            "Marble",
            "Granite",
            "Brick",
            "Pebble",
            "Sand",
            "Fabric",
            "SmoothPlastic",
            "Metal",
            "WoodPlanks",
            "Cobblestone",
            "Neon",
            "Glass"
        }
        HDAdminMain.rankTypes = {
            Auto = 4,
            Perm = 3,
            Server = 2,
            Temp = 1
        }

        if p2 == "Server" then
            HDAdminMain.pd = {}
            HDAdminMain.sd = {}
            HDAdminMain.permissions = {
                friends = 0,
                freeAdmin = 0,
                vipServerOwner = 0,
                vipServerPlayer = 0,
                owner = true,
                specificUsers = {},
                gamepasses = {},
                assets = {},
                groups = {}
            }
            HDAdminMain.commandInfo = {}
            HDAdminMain.commandRanks = {}
            HDAdminMain.infoOnAllCommands = {
                Contributors = {},
                Tags = {},
                Prefixes = {},
                Aliases = {},
                UndoAliases = {},
                ChatCommands = {},
                Override = {}
            }
            HDAdminMain.morphNames = {}
            HDAdminMain.toolNames = {}
            HDAdminMain.commands = {}
            HDAdminMain.playersRanked = {}
            HDAdminMain.playersUnranked = {}
            HDAdminMain.settings.UniversalPrefix = "!"
            HDAdminMain.settings.ChatPrefix = "/"
            HDAdminMain.serverAdmins = {}
            HDAdminMain.owner = {}
            HDAdminMain.ownerId = game.CreatorId
            HDAdminMain.isGroupGame = false

            if game.CreatorType == Enum.CreatorType.Group then
                local ok, result

                for _ = 1, 10 do
                    local function v1() -- line: 86
                        -- upvalues: HDAdminMain (copy)
                        return HDAdminMain.groupService:GetGroupInfoAsync(game.CreatorId).Owner
                    end

                    ok, result = pcall(v1)

                    if ok then
                        break
                    end

                    task.wait(1)
                end

                if ok then
                    HDAdminMain.ownerId = result.Id
                    HDAdminMain.ownerName = result.Name
                    HDAdminMain.isGroupGame = true
                end
            end

            local function v2() -- line: 98
                -- upvalues: HDAdminMain (copy)
                return HDAdminMain.marketplaceService:GetProductInfo(game.PlaceId, Enum.InfoType.Asset)
            end

            local ok, result = pcall(v2)
            local t2 = {
                Name = "GameNameFailedToLoad"
            }

            if not ok then
                result = t2
            end

            HDAdminMain.gameInfo = result
            HDAdminMain.gameName = result.Name
            HDAdminMain.listOfTools = {}
            HDAdminMain.ranksAllowedToJoin = 0
            HDAdminMain.logs = {
                command = {}
            }
            HDAdminMain.isStudio = HDAdminMain.runService:IsStudio()
            HDAdminMain.serverBans = {}
            HDAdminMain.blacklistedVipServerCommands = {}
            HDAdminMain.banned = {}
            HDAdminMain.commandBlocks = {}

            for i = 1, 3 do
                local function v3() -- line: 122
                    -- upvalues: i (copy), HDAdminMain (copy)
                    HDAdminMain.physicsService:RegisterCollisionGroup("Group" .. i)
                end

                pcall(v3)
            end

            HDAdminMain.physicsService:CollisionGroupSetCollidable("Group1", "Group2", false)
        elseif p2 == "Client" then
            HDAdminMain.qualifiers = {
                "me",
                "all",
                "others",
                "random",
                "admins",
                "nonAdmins",
                "friends",
                "nonFriends",
                "NBC",
                "BC",
                "TBC",
                "OBC",
                "R6",
                "R15",
                "rthro",
                "nonRthro"
            }
            HDAdminMain.colors = {}
            HDAdminMain.topbarEnabled = true
            HDAdminMain.blur = Instance.new("BlurEffect", HDAdminMain.camera)
            HDAdminMain.blur.Size = 0
            HDAdminMain.commandMenus = {}
            HDAdminMain.commandsToDisableCompletely = {
                laserEyes = true,
                dance = true
            }
            HDAdminMain.commandsActive = {}
            HDAdminMain.commandsAllowedToUse = {}
            HDAdminMain.commandsWithMenus = {
                Type1 = {
                    laserEyes = { "Info", "Press and hold to activate." },
                    fly = { "Input", "Speed" },
                    fly2 = { "Input", "Speed" },
                    noclip = { "Input", "Speed" },
                    noclip2 = { "Input", "Speed" }
                },
                Type2 = {
                    cmdbar2 = {}
                },
                Type3 = {
                    chatHijacker = {}
                },
                Type17 = {
                    dance = { "Input", "Speed" }
                }
            }
            HDAdminMain.commandSpeeds = {
                fly = 50,
                fly2 = 50,
                noclip = 100,
                noclip2 = 25,
                dance = 1
            }

            for v4, v5 in pairs(HDAdminMain.commandSpeeds) do
                local v6 = HDAdminMain.settings.CommandLimits[v4]

                if v6 then
                    local Limit = v6.Limit

                    if Limit < v5 then
                        HDAdminMain.commandSpeeds[v4] = Limit
                    end
                end
            end

            HDAdminMain.infoFramesViewed = {
                Speed = true
            }
        end

        table.sort(HDAdminMain.settings.Ranks, function(p3, p4) -- line: 183
            return p3[1] < p4[1]
        end)
    end
}
