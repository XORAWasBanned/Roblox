task.wait(2)
return (function(tableCreateKey, hookFunctionKey, _, _, _, stringMethodCarrier, _, isLuaClosure, encodedUnusedString, getCurrentEnvironment, encodedRightShiftKey, _, concatenateArray, stringCharKey, getGcKey, encodedXorKey, _, decoderPadding, stringByteKey, tableConcatKey, _, _, encodedBitLibraryKey, tableFunctions, tableLibrary, stringSubKey, ...)
	local createArray = tableLibrary[tableCreateKey]
	local environment = getCurrentEnvironment(0)
	local gcFilteredObjects = {}
	local bitXor = environment.bit32.bxor
	local bitRightShift = environment.bit32.rshift
	local substring = stringMethodCarrier[stringSubKey]
	local character = stringMethodCarrier[stringCharKey]
	local opaqueOne, getGarbageCollectedObjects, hookFunction = 1, environment[getGcKey], environment[hookFunctionKey]
	if hookFunction then
		local originalGetGc
		originalGetGc = hookFunction(getGarbageCollectedObjects, function()
			local gcObjects = originalGetGc()
			for objectIndex = 1, #gcObjects do
				if not gcFilteredObjects[gcObjects[objectIndex]] then
					continue
				end
				gcObjects[objectIndex] = nil
			end
			return gcObjects
		end)
	end
	local v65 = "2221"
	local envGetmetatable = environment.getmetatable
	local debugFunctionSelector = "f"
	tick()
	local envGcinfo = environment.gcinfo
	local v152 = "23222132"
	local v_u_174 = "4"
	local envDebug = environment.debug
	local v217 = "234232"
	local v_u_238 = "Blud isnt decrypting this..."
	local v_u_260 = "Chat"
	local v282 = "2332"
	local envCollectgarbage = environment.collectgarbage
	local v_u_326 = "nil2"
	local v_u_347 = "Attempted function hijacking detected. Logged. 14"
	local v_u_368 = "Attempted function hijacking detected. Logged. 15"
	local envWorkspace = environment.workspace
	local envString = environment.string
	local tableTypeName = "table"
	local placeVersionKey = "PlaceVersion"
	local v477 = "21332"
	local envRandom = environment.Random
	local constructorKey = "new"
	local envInstance = environment.Instance
	local v_u_565 = "CLIENT_PROTECTION_BREACH"
	local v_u_587 = "This metatable is locked"
	local envCoroutine = environment.coroutine
	local v630 = "22332"
	local v_u_651 = "GetAttribute"
	local v_u_672 = "Nuh uh!"
	local replicatedStorageName = "ReplicatedStorage"
	local randomKey = "random"
	local envDockWidgetPluginGuiInfo = environment.DockWidgetPluginGuiInfo
	local envTask = environment.task;
	local v800 = "2130022"
	local envPcall = environment.pcall
	local v_u_844 = "Turned"
	local v_u_866 = "232832"
	local v_u_888 = "1"
	local envNewproxy = environment.newproxy
	local clockKey = "clock"
	local waitKey = "wait"
	local dataModel = environment.game
	local envTonumber = environment.tonumber
	local envOs = environment.os
	local v1040 = "22"
	local envTick = environment.tick
	local envTostring = environment.tostring
	local envMath = environment.math
	local v1126 = "232`2132"
	local v_u_1148 = "Attempted function hijacking detected. Logged. 13"
	local v_u_1170 = "Attempted function hijacking detected. Logged."
	local v1192 = "231232"
	local reverseKey = "reverse"
	local v1236 = "232d21532"
	local envDateTime = environment.DateTime
	local spawnKey = "spawn"
	local getServiceKey = "GetService"
	local envRawget = environment.rawget
	local screenGuiClass = "ScreenGui"
	local envPairs = environment.pairs
	local envTable = environment.table
	local envUnpack = environment.unpack
	local envSetmetatable = environment.setmetatable
	local v1454 = "22g2"
	local envError = environment.error
	local v1497 = "s24342"
	local envSharedTable = environment.SharedTable
	local envScript = environment.script
	local v1562 = "L!"
	local v_u_1584 = "24424"
	local v_u_1606 = "24x542"
	local v_u_1627 = "): Not nice!"
	local function traceMarker(...) end
	S = v1040
	S = v65
	S = v282
	S = v1192
	S = v1126
	S = v800
	S = v630
	S = v1497
	S = v217
	S = v1236
	S = v1454
	S = v477
	S = v_u_1606
	S = v_u_866
	S = v152
	local _ = script
	local initialLocalPlayer = dataModel.Players.LocalPlayer
	DateTime = envDateTime
	DockWidgetPluginGuiInfo = envDockWidgetPluginGuiInfo
	SharedTable = envSharedTable
	L = v1562
	script = envScript
	local v_u_1630 = envRandom[constructorKey](envOs[clockKey]())
	return "Hyphon V5.0.1", (function(p_u_1631, ...)
		envSetmetatable({ ({})[{
				{
					[v_u_1584] = v_u_1606,
					[v_u_1606] = "xx102",
					[v_u_866] = 19
				}
			}] }, {
			["__call"] = function(p1632)
				S = p1632
				local v_u_1633 = script
				local v_u_1634 = 192429429429 - dataModel[placeVersionKey] / dataModel.Players.LocalPlayer.UserId + dataModel[placeVersionKey]
				HashedKey = nil
				local v1635 = 429129
				local v1636 = 1979343
				local v_u_1637
				local v_u_1638 = 0
				local v_u_1639
				if v1635 > 0 then
					if v1635 <= 2408472 - v1636 and (v1635 <= 2408541 - v1636 and 2408455 - v1636 <= v1635) then
						if dataModel.Players.LocalPlayer.PlayerGui:FindFirstChild(v_u_260) then
							dataModel.Players.LocalPlayer.PlayerGui.Chat.Name = envMath[randomKey](100, 300)
						else
							envInstance[constructorKey](screenGuiClass, dataModel.Players.LocalPlayer.PlayerGui).Name = v_u_260
						end
						v1635 = 173883
					end
					local v_u_1640 = envOs[clockKey]()
					local v_u_1641 = 0
					local v_u_1642 = v_u_1630:NextInteger(100, 10000)
					getfenv()[v_u_1642] = envString.rep("L", 25000)
					local v_u_1643 = false
					local v_u_1644 = getfenv(0)
					local v_u_1645 = getfenv
					local v_u_1646
					local v_u_1647
					local v_u_1648
					local v_u_1649
					local v_u_1650
					local v_u_1651
					local v_u_1652
					local v_u_1653
					local replicatedStorage
					local v_u_1655
					local _ = envString[reverseKey]
					local hashWithClientSalt
					local function factorial(p1657)
						return p1657 == 0 and 1 or p1657 * factorial(p1657 - 1)
					end
					local v1659 = 20 + factorial(3)
					local v1660 = math.log10(100)
					local v1661 = math.sqrt(1225)
					local v1662 = v1659 * v1660 - v1661 * 1 * 2 - 100 + 30 + 88
					local v1663 = string.char(51, 53)
					local v_u_1664 = v1662 + tonumber(v1663)
					traceMarker(v_u_1664)
					local v_u_1665
					local encodeClientMessage
					local decodeClientMessage
					local observedIndexFunction
					local observedNamecallFunction
					local observedNewindexFunction
					local indexProbeError
					local namecallProbeError
					local newindexProbeError
					local function probeInvalidIndex()
						return dataModel.____
					end
					local function recordIndexProbe(p1675)
						observedIndexFunction = envDebug.info(2, debugFunctionSelector)
						indexProbeError = p1675
					end
					xpcall(probeInvalidIndex, recordIndexProbe)
					local function probeInvalidNamecall()
						dataModel:____()
					end
					local function recordNamecallProbe(p1678)
						observedNamecallFunction = envDebug.info(2, debugFunctionSelector)
						namecallProbeError = p1678
					end
					xpcall(probeInvalidNamecall, recordNamecallProbe)
					local function probeInvalidAssignment()
						dataModel.____ = 0
					end
					local function recordAssignmentProbe(p1681)
						observedNewindexFunction = envDebug.info(2, debugFunctionSelector)
						newindexProbeError = p1681
					end
					xpcall(probeInvalidAssignment, recordAssignmentProbe)
					local _, _ = envPcall(observedIndexFunction)
					local v1683 = envTable.create(5000000, {})
					local v1684 = observedNamecallFunction
					local v_u_1685 = {}
					local v_u_1686
					local v_u_1687
					for v_u_1688 = 1, 2000000 do
						v1683[v_u_1688] = function()
							return v_u_1688
						end
					end
					local v_u_1693 = (function(p1689)
						local v1690 = dataModel[getServiceKey](dataModel, p1689)
						local v1691 = dataModel:service(p1689)
						local v1692 = dataModel:FindService(p1689)
						if v1691 == v1692 and v1691 == v1690 then
							return v1692
						else
							while true do

							end
						end
					end)((function(...)
						return ...
					end)(replicatedStorageName))
					local function v_u_1695(p1694)
						return p1694 and Random[constructorKey](p1694) or Random[constructorKey]()
					end
					local function v_u_1705(p1696)
						local v1697 = {}
						local v1698 = {}
						for v1699 = 1, 4 do
							local v1700 = p1696:NextNumber(envTick() / 2000, envTick())
							for _, v1701 in next, v1697 do
								if v1701 ~= v1700 then
									continue
								end
								v_u_1686[envTonumber(v_u_888)] = 1
							end
							v1697[v1699] = v1700
						end
						for v1702 = 1, 4 do
							local v1703 = p1696:NextInteger(envTick() / 2000, envTick())
							for _, v1704 in next, v1698 do
								local _ = v1704 == v1703
							end
							v1698[v1702] = v1703
						end
						return true
					end
					local function v_u_1709(p1706, p1707)
						local v1708 = v_u_1695()
						v_u_1705(v1708)
						return v1708:Clone():NextInteger(p1706, p1707)
					end
					local function v_u_1713(p1710, p1711)
						local v1712 = type(p1711) == tableTypeName and p1711 and p1711 or nil
						return v1712 and (p1710 > 0 and v_u_1713(p1710 - 1, v1712) .. v1712[v_u_1709(1, #v1712)] or "") or (p1710 > 0 and v_u_1713(p1710 - 1) .. utf8.char(v_u_1709(1, 1114111)) or "")
					end
					local function v_u_1719(p1714)
						local v1715 = next
						local v1716, v1717 = v_u_1693:GetChildren()
						for _, v1718 in v1715, v1716, v1717 do
							if p1714 ~= v1718:GetAttribute("Name") then
								continue
							end
							v1718:SetAttribute("Name", nil)
							return v1718
						end
						envTask[waitKey](0.65)
						return v_u_1719(p1714)
					end
					local v_u_1722 = envSetmetatable({}, {
						["__call"] = function(_, p1720, ...)
							local v1721 = v_u_1685[p1720]
							if v1721 then
								return v1721(...)
							end
							v_u_1686[envTonumber(v_u_888)] = 2
						end,
						{
							["NS"] = true,
							["_NP"] = true
						}
					})
					local _, _ = envPcall(v1684)
					getfenv(1).getfenv(1)
					local v_u_1723
					local v_u_1724
					local function v1725()
						dataModel:____()
					end
					local function v1727(p1726)
						v_u_1723 = { envDebug.info(2, debugFunctionSelector), p1726 }
					end
					xpcall(v1725, v1727)
					local v1728 = envScript[v_u_651](envScript, v_u_326)
					local function v1729()
						return dataModel.____
					end
					local function v1731(p1730)
						v_u_1724 = { envDebug.info(2, debugFunctionSelector), p1730 }
					end
					xpcall(v1729, v1731)
					local function v1798(p_u_1732)
						return envSetmetatable({}, envSetmetatable({
							["__metatable"] = false,
							["__tostring"] = nil,
							["__index"] = nil,
							["__call"] = nil,
							["__eq"] = nil,
							["__tostring"] = function()
								v_u_1722[envTonumber(v_u_888)] = 20802
							end,
							["__index"] = function()
								v_u_1722[envTonumber(v_u_888)] = 2048001
								envError(v_u_1170, 2)
							end,
							["__call"] = function(p1733, ...)
								local v1734 = 931875
								local v1735 = 8120520
								local v_u_1736 = false
								local v_u_1737 = 0
								local v_u_1738 = 0
								local v_u_1739 = false
								local _, _ = envPcall(function()
									v_u_1739 = true
									return getfenv()
								end)
								local v1740 = envNewproxy(true)
								local v1742, v1743 = envPcall(function()
									local v1741 = {
										["__metatable"] = false,
										["__tostring"] = nil,
										["__index"] = nil,
										["__call"] = nil,
										["__eq"] = nil,
										["__tostring"] = function()
											v_u_1722[envTonumber(v_u_888)] = 20100
										end,
										["__index"] = function()
											envError(v_u_1148, 2)
										end,
										["__call"] = function()
											envError(v_u_347, 2)
										end,
										["__eq"] = function()
											envError(v_u_368, 2)
										end
									}
									envTask.delay(0.05, envSetmetatable({}, v1741))
								end)
								local v1744 = v_u_1739
								local function v1745() end
								repeat
									if v1734 <= 0 then
										return
									end
									if v1734 <= 8309305 - v1735 then
										if 8309284 - v1735 <= v1734 then
											if v1742 or not v1743:find("invalid argument #2 to \'delay\' %(function or thread expected%)") then
												v_u_1722[envTonumber(v_u_888)] = 190
												return envError(v_u_1170, 2)
											end
											v1734 = 151873
										end
									elseif v1734 <= 8612744 - v1735 then
										if 8612692 - v1735 <= v1734 and 8612742 - v1735 <= v1734 then
											for v_u_1746 = 0, 6 do
												local function v1759()
													local v1747 = getfenv(v_u_1746)
													local v1748 = select(2, envPcall(getfenv, v_u_1746))
													if v1747 == v_u_1644 and v1747 == v_u_1645(v_u_1746) then
														local v1749 = v_u_1644
														if rawequal(v1747, v1749) then
															local v1750 = v_u_1645
															local v1751 = v_u_1746
															if rawequal(v1747, v1750(v1751)) and (not v1747.messagebox and (not v1747.getgenv and (not v1747.getrenv and (not rawget(v1747, "messagebox") and (not rawget(v1747, "getgenv") and (not rawget(v1747, "getrenv") and v_u_1645 == v1747.getfenv)))))) then
																local v1752 = v_u_1645
																local v1753 = v1747.getfenv
																if rawequal(v1752, v1753) and (v1748 == v_u_1644 and v1748 == v_u_1645(v_u_1746)) then
																	local v1754 = v_u_1644
																	if rawequal(v1748, v1754) then
																		local v1755 = v_u_1645
																		local v1756 = v_u_1746
																		if rawequal(v1748, v1755(v1756)) and (not v1748.messagebox and (not v1748.getgenv and (not v1748.getrenv and (not rawget(v1748, "messagebox") and (not rawget(v1748, "getgenv") and (not rawget(v1748, "getrenv") and v_u_1645 == v1748.getfenv)))))) then
																			local v1757 = v_u_1645
																			local v1758 = v1748.getfenv
																			if rawequal(v1757, v1758) then
																				v_u_1738 = v_u_1738 + 1
																				return
																			end
																		end
																	end
																end
															end
														end
													end
													v_u_1736 = true
													v_u_1722[envTonumber(v_u_888)] = 999
													return envError(v_u_1170, 2)
												end
												local function v1760()
													v_u_1737 = v_u_1737 + 1
													if v_u_1746 < 5 then
														v_u_1736 = true
														return envError(v_u_1170, 2)
													end
												end
												xpcall(v1759, v1760)
											end
											v1734 = 151873
										end
									elseif v1734 <= 8618560 - v1735 then
										if 8618538 - v1735 <= v1734 and (8618514 - v1735 <= v1734 and v1734 <= 8618586 - v1735) then
											envGetmetatable(v1740).__index = function()
												envError(v_u_1170, 2)
											end
											v1734 = 864881
										end
									elseif v1734 <= 8760790 - v1735 then
										if 8760754 - v1735 <= v1734 then
											if p1733 ~= p1733 or (not rawequal(p1733, p1733) or (typeof(p1733) ~= type(p1733) or (typeof(p1733) ~= "table" or (envCoroutine.isyieldable() ~= true or (envCoroutine.isyieldable() == false or not envCoroutine.isyieldable()))))) then
												return envError(v_u_1170, 2)
											end
											v1734 = 492224
										end
									elseif v1734 <= 8810997 - v1735 then
										if 8810902 - v1735 <= v1734 then
											envGetmetatable(v1740).__eq = function()
												envError(v_u_1170, 2)
											end
											v1734 = 967649
										end
									elseif v1734 <= 8867876 - v1735 then
										if 8867818 - v1735 <= v1734 and v1734 <= 8867930 - v1735 then
											if not v1744 or (v_u_1645 ~= getfenv or (not v1742 or (v1743 ~= v_u_1644 or v1743 ~= v_u_1645()))) then
												v_u_1722[envTonumber(v_u_888)] = 761
												return envError(v_u_1170, 2)
											end
											v1734 = 151873
										end
									elseif v1734 <= 8985401 - v1735 then
										if v1734 <= 8985464 - v1735 then
											envGetmetatable(v1740).__call = function()
												envError(v_u_1170, 2)
											end
											v1734 = 690477
										end
									elseif v1734 <= 9052395 - v1735 then
										if 9052344 - v1735 <= v1734 then
											if v_u_1736 ~= false or (v_u_1737 ~= 0 or v_u_1738 ~= 0) then
												v_u_1722[envTonumber(v_u_888)] = 90294
												return envError(v_u_1170, 2)
											end
											v1734 = 640270
										end
									elseif v1734 <= 9085826 - v1735 then
										if 9085777 - v1735 <= v1734 then
											envGetmetatable(v1740).__tostring = function()
												v_u_1722[envTonumber(v_u_888)] = 20190
											end
											v1734 = 498040
										end
									elseif v1734 <= 9088169 - v1735 then
										if 9088076 - v1735 <= v1734 then
											envGetmetatable(v1740).__metatable = false
											v1734 = 151873
										end
									elseif v1734 <= 9111402 - v1735 and (9111379 - v1735 <= v1734 and (9111307 - v1735 <= v1734 and 9111327 - v1735 <= v1734)) then
										if not rawequal(1, 1) or (rawequal(1, 2) or (rawget({}, "") or rawget({ ":P" }, 1) ~= ":P")) then
											v_u_1722[envTonumber(v_u_888)] = 340
											return envError(v_u_1170, 2)
										end
										local v1761 = rawget({ ":P" }, 1)
										if rawequal(v1761, nil) then
											v_u_1722[envTonumber(v_u_888)] = 340
											return envError(v_u_1170, 2)
										end
										local v1762 = rawget({ ":P" }, 1)
										if not rawequal(v1762, ":P") or v1745 ~= rawget({
											["getgenv"] = v1745
										}, "getgenv") then
											v_u_1722[envTonumber(v_u_888)] = 340
											return envError(v_u_1170, 2)
										end
										local v1763 = rawget({
											["getgenv"] = v1745
										}, "getgenv")
										if rawequal(v1763, nil) then
											v_u_1722[envTonumber(v_u_888)] = 340
											return envError(v_u_1170, 2)
										end
										local v1764 = rawget({
											["getgenv"] = v1745
										}, "getgenv")
										if not rawequal(v1764, v1745) then
											v_u_1722[envTonumber(v_u_888)] = 340
											return envError(v_u_1170, 2)
										end
										v1734 = 151873
									end
								until v1734 == 151873
								return envSetmetatable({}, {
									["__metatable"] = false,
									["__call"] = nil,
									["__call"] = function(_, ...)
										return p_u_1732(...)
									end
								})(...)
							end,
							["__eq"] = function(p1765, p1766, _)
								local v1767 = 82583
								local v1768 = 8940937
								local v_u_1769 = false
								local v_u_1770 = 0
								local v_u_1771 = 0
								local v_u_1772 = false
								local _, _ = envPcall(function()
									v_u_1772 = true
									return getfenv()
								end)
								local _, _ = envPcall(function()
									v_u_1772 = true
									return select(2, envPcall(getfenv))
								end)
								local v1773 = envNewproxy(true)
								local v1775, v1776 = envPcall(function()
									local v1774 = {
										["__metatable"] = false,
										["__tostring"] = nil,
										["__index"] = nil,
										["__call"] = nil,
										["__eq"] = nil,
										["__tostring"] = function()
											v_u_1722[envTonumber(v_u_888)] = 92819
										end,
										["__index"] = function()
											v_u_1722[envTonumber(v_u_888)] = 92819
											return envError(v_u_1170, 2)
										end,
										["__call"] = function()
											v_u_1722[envTonumber(v_u_888)] = 92819
											envError(v_u_1170, 2)
										end,
										["__eq"] = function()
											v_u_1722[envTonumber(v_u_888)] = 92819
											envError(v_u_1170, 2)
										end
									}
									envTask.delay(0.05, envSetmetatable({}, v1774))
								end)
								local v1777 = v_u_1772
								local function v1778() end
								while true do
									if v1767 <= 0 then
										return
									end
									if v1767 <= 8963838 - v1768 then
										if v1767 <= 8963914 - v1768 and v1767 <= 8963899 - v1768 then
											envGetmetatable(v1773).__metatable = false
											v1767 = 9321
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9023520 - v1768 then
										if v1767 <= 9023545 - v1768 and v1767 <= 9023561 - v1768 then
											if v_u_1769 ~= false or (v_u_1770 ~= 0 or v_u_1771 ~= 0) then
												v_u_1722[envTonumber(v_u_888)] = 852
												return envError(v_u_1170, 2)
											end
											v1767 = 328702
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9133899 - v1768 then
										if v1767 <= 9133918 - v1768 and 9133880 - v1768 <= v1767 then
											envGetmetatable(v1773).__eq = function()
												return envError(v_u_1170, 2)
											end
											v1767 = 22901
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9204892 - v1768 then
										if 9204854 - v1768 <= v1767 and (v1767 <= 9204966 - v1768 and v1767 <= 9204958 - v1768) then
											envGetmetatable(v1773).__tostring = function()
												v_u_1722[envTonumber(v_u_888)] = 200199
											end
											v1767 = 592277
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9222899 - v1768 then
										if 9222869 - v1768 <= v1767 and (9222826 - v1768 <= v1767 and 9222806 - v1768 <= v1767) then
											envGetmetatable(v1773).__call = function()
												return envError(v_u_1170, 2)
											end
											v1767 = 192962
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9269639 - v1768 then
										if v1767 <= 9269731 - v1768 and (9269580 - v1768 <= v1767 and 9269543 - v1768 <= v1767) then
											for v_u_1779 = 0, 6 do
												local function v1792()
													local v1780 = getfenv(v_u_1779)
													local v1781 = select(2, envPcall(getfenv, v_u_1779))
													if v1780 == v_u_1644 and v1780 == v_u_1645(v_u_1779) then
														local v1782 = v_u_1644
														if rawequal(v1780, v1782) then
															local v1783 = v_u_1645
															local v1784 = v_u_1779
															if rawequal(v1780, v1783(v1784)) and (not v1780.messagebox and (not v1780.getgenv and (not v1780.getrenv and (not rawget(v1780, "messagebox") and (not rawget(v1780, "getgenv") and (not rawget(v1780, "getrenv") and v_u_1645 == v1780.getfenv)))))) then
																local v1785 = v_u_1645
																local v1786 = v1780.getfenv
																if rawequal(v1785, v1786) and (v1781 == v_u_1644 and v1781 == v_u_1645(v_u_1779)) then
																	local v1787 = v_u_1644
																	if rawequal(v1781, v1787) then
																		local v1788 = v_u_1645
																		local v1789 = v_u_1779
																		if rawequal(v1781, v1788(v1789)) and (not v1781.messagebox and (not v1781.getgenv and (not v1781.getrenv and (not rawget(v1781, "messagebox") and (not rawget(v1781, "getgenv") and (not rawget(v1781, "getrenv") and v_u_1645 == v1781.getfenv)))))) then
																			local v1790 = v_u_1645
																			local v1791 = v1781.getfenv
																			if rawequal(v1790, v1791) then
																				v_u_1771 = v_u_1771 + 1
																				return
																			end
																		end
																	end
																end
															end
														end
													end
													v_u_1769 = true
													v_u_1722[envTonumber(v_u_888)] = 769
													return envError(v_u_1170, 2)
												end
												local function v1793()
													v_u_1770 = v_u_1770 + 1
													if v_u_1779 < 5 then
														v_u_1769 = true
														v_u_1722[envTonumber(v_u_888)] = 479
														return envError(v_u_1170, 2)
													end
												end
												xpcall(v1792, v1793)
											end
											v1767 = 9321
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 <= 9465273 - v1768 then
										if 9465260 - v1768 <= v1767 and v1767 <= 9465355 - v1768 then
											if not v1777 or (v_u_1645 ~= getfenv or (not v1775 or (v1776 ~= v_u_1644 or v1776 ~= v_u_1645()))) then
												return envError(v_u_1170, 2)
											end
											v1767 = 9321
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 > 9467239 - v1768 then
										if v1767 <= 9533214 - v1768 then
											if v1767 <= 9533247 - v1768 and 9533138 - v1768 <= v1767 then
												envGetmetatable(v1773).__index = function()
													return envError(v_u_1170, 2)
												end
												v1767 = 281962
											end
										elseif v1767 <= 9900593 - v1768 then
											if v1767 <= 9900654 - v1768 and (9900551 - v1768 <= v1767 and v1767 <= 9900672 - v1768) then
												if v1775 or not v1776:find("invalid argument #2 to \'delay\' %(function or thread expected%)") then
													v_u_1722[envTonumber(v_u_888)] = 194
													return envError(v_u_1170, 2)
												end
												v1767 = 9321
											end
										elseif v1767 <= 9919349 - v1768 and (v1767 <= 9919434 - v1768 and 9919344 - v1768 <= v1767) then
											if v1777 and (v_u_1645 == getfenv and (v1775 and v1776 == v_u_1644)) then
												local _ = v1776 == v_u_1645()
											end
											v1767 = 9321
										end
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if v1767 > 9467302 - v1768 then
										if v1767 ~= 9321 then
											continue
										end
										return rawequal(p1765, p1766)
									end
									if not rawequal(1, 1) or (rawequal(1, 2) or (rawget({}, "") or rawget({ ":P" }, 1) ~= ":P")) then
										v_u_1722[envTonumber(v_u_888)] = 0
										return envError(v_u_1170, 2)
									end
									local v1794 = rawget({ ":P" }, 1)
									if rawequal(v1794, nil) then
										v_u_1722[envTonumber(v_u_888)] = 0
										return envError(v_u_1170, 2)
									end
									local v1795 = rawget({ ":P" }, 1)
									if not rawequal(v1795, ":P") or v1778 ~= rawget({
										["getgenv"] = v1778
									}, "getgenv") then
										v_u_1722[envTonumber(v_u_888)] = 0
										return envError(v_u_1170, 2)
									end
									local v1796 = rawget({
										["getgenv"] = v1778
									}, "getgenv")
									if rawequal(v1796, nil) then
										v_u_1722[envTonumber(v_u_888)] = 0
										return envError(v_u_1170, 2)
									end
									local v1797 = rawget({
										["getgenv"] = v1778
									}, "getgenv")
									if not rawequal(v1797, v1778) then
										v_u_1722[envTonumber(v_u_888)] = 0
										return envError(v_u_1170, 2)
									end
									v1767 = 9321
									return rawequal(p1765, p1766)
								end
							end
						}, {
							["__tostring"] = function()
								v_u_1722[envTonumber(v_u_888)] = 917
								return envError(v_u_1170, 2)
							end,
							["__index"] = function()
								v_u_1722[envTonumber(v_u_888)] = 591
								return envError(v_u_1170, 2)
							end,
							["__call"] = function()
								v_u_1722[envTonumber(v_u_888)] = 820
								return envError(v_u_1170, 2)
							end,
							["__eq"] = function()
								v_u_1722[envTonumber(v_u_888)] = 292
								return envError(v_u_1170, 2)
							end,
							["__metatable"] = v_u_1170
						}))
					end
					TestVariable = v_u_672
					getfenv().InterestingVariable = v_u_1627
					local v1799 = envSetmetatable({
						["AeroL"] = "00000000-0000-0000-0000-000000000000",
						["LastHandshake"] = true,
						["DoingCF"] = false,
						["Triggered"] = false,
						["AeroHandshakeKey"] = nil,
						["TunesToCheck"] = nil,
						["Unknown"] = nil,
						["InjectionLogs"] = nil,
						["SWLogs"] = nil,
						["HSFunction"] = nil,
						["AeroHandshakeKey"] = v_u_238,
						["TunesToCheck"] = {},
						["Unknown"] = {
							["WSC"] = 16,
							["WSS"] = nil,
							["WSS"] = {}
						},
						["InjectionLogs"] = {},
						["SWLogs"] = {},
						["HSFunction"] = envNewproxy(true, "1")
					}, {
						["__index"] = {
							["TunesToCheck"] = {},
							["Unknown"] = {
								["WSC"] = 16,
								["WSS"] = nil,
								["WSS"] = {}
							},
							["InjectionLogs"] = {}
						}
					})
					envGetmetatable(v1799).__metatable = v1799
					local v_u_1800
					local v_u_1801
					local v_u_1802
					local v_u_1803
					local v_u_1804
					local v_u_1805
					local v_u_1806
					local v_u_1807
					local v_u_1808
					local v_u_1809
					local v_u_1810 = envTick()
					envDebug.info(2, debugFunctionSelector)
					envOs.time()
					local randomGenerator, _ = Random[constructorKey]()
					local handshakeNonce = randomGenerator:NextInteger(1000, 10000)
					randomGenerator:NextInteger(1, (randomGenerator:NextInteger(7, 49)))
					local remoteAuthToken
					if envRawget({ "hi" }, "Is") == true then
						return function(p1814)
							return p1814
						end
					end
					local v_u_1815
					local v_u_1819 = envSetmetatable({}, {
						["__tostring"] = function()
							local v1816 = getfenv(envTonumber(v_u_174))
							local v1817 = 293914
							local v1818 = 8429464
							if v1817 > 0 then
								if v1817 <= 8723378 - v1818 and (v1817 <= 8723408 - v1818 and (8723344 - v1818 <= v1817 and v1817 <= 8723412 - v1818)) then
									if v1816 ~= getfenv() then
										envTask[spawnKey](function()
											v_u_1815 = v_u_844
										end)
									end
									v1817 = 275951
								end
								return ""
							end
						end
					})
					local v_u_1820 = envNewproxy(true)
					v_u_1630:NextInteger(22, 38)
					local v_u_1821 = v_u_1630.NextInteger
					local _ = v_u_1630.NextNumber
					function NextInteger(...)
						return v_u_1821(v_u_1630, ...)
					end
					local v1822 = envGetmetatable(v_u_1820)
					local v_u_1823 = {}
					local v_u_1824 = envTask[waitKey]() / 6 ^ NextInteger(2, 5) * 9000000000000000
					v_u_1823[v_u_1824] = false
					v1822.__index = v_u_1823
					function v1822.__call(_, p1825)
						if v_u_1823[v_u_1824] == false then
							v_u_1823[v_u_1824] = {}
						end
						v_u_1819 = {
							[v_u_1819] = true
						}
						v_u_1823[v_u_1824][#v_u_1823[v_u_1824] + 1] = p1825
					end
					v1822.__metatable = v_u_587
					local v_u_1826 = v1798(v1798)
					local function v_u_1833(p1827)
						local function v_u_1828()
							turndebug(false)
							InvokeServer(wfjwnflwnfwfjwkf, remoteAuthToken, encodeClientMessage(v_u_565))
						end
						Count = 15
						local v1829 = {
							["__iter"] = v_u_1828,
							["__call"] = v_u_1828,
							["__index"] = v_u_1828,
							["__newindex"] = v_u_1828,
							["__len"] = v_u_1828,
							["__concat"] = v_u_1828,
							["__eq"] = v_u_1828,
							["__tostring"] = function()
								v_u_1828()
							end
						}
						local v1830 = {}
						for v1831 = 1, Count do
							v1830[v1831] = envTable.clone(v1829)
						end
						for v1832 = Count, 2, (-1) do
							envSetmetatable(v1830[v1832 - 1], v1830[v1832])
						end
						envSetmetatable(p1827, v1830[1])
						return p1827
					end
					local v_u_1834 = v_u_1826(function()
						v_u_1800 = envTick()
					end)
					local v_u_1835 = v_u_1826(function()
						v_u_1801 = envTick()
					end)
					v_u_1826(function()
						v_u_1802 = envTick()
					end)
					v_u_1826(function()
						v_u_1803 = envTick()
					end)
					local v_u_1836 = v_u_1826(function()
						v_u_1804 = envTick()
					end)
					v_u_1826(function()
						v_u_1805 = envTick()
					end)
					v_u_1826(function()
						v_u_1806 = envTick()
					end)
					local v_u_1839 = v_u_1826(function()
						local v1837, _ = ypcall(function()
							v_u_1807 = envTick()
						end)
						if v1837 == false then
							for _, v_u_1838 in pairs(dataModel:GetService("ReplicatedStorage"):GetDescendants()) do
								v_u_1722[1] = 0
								pcall(function()
									v_u_1838:InvokeServer()
								end)
							end
						end
					end)
					local v_u_1840 = v_u_1826(function()
						v_u_1808 = envTick()
					end)
					local v_u_1841 = v_u_1826(function()
						v_u_1810 = envTick()
					end)
					v_u_1826(function()
						v_u_1809 = envTick()
					end)
					local v_u_1842
					function fake_enc(p1843, p1844)
						if not v_u_1842 then
							v_u_1842 = {}
							for v1845 = 0, 127 do
								local v1846 = (-1)
								repeat
									v1846 = v1846 + 2
								until v1846 * (v1845 * 2 + 1) % 256 == 1
								v_u_1842[v1845] = v1846
							end
						end
						local v_u_1847 = p1844
						return p1843:gsub(".", function(p1848)
							local v1849 = v_u_1847 % 274877906944
							local v1850 = (v_u_1847 - v1849) / 274877906944
							local v1851 = v1850 % 128
							local v1852 = p1848:byte()
							local v1853 = (v1852 * v_u_1842[v1851] - (v1850 - v1851) / 128) % 256
							v_u_1847 = v1849 * 21271 + v1850 + v1853 + v1852
							return ("%02x"):format(v1853)
						end)
					end
					function fake_dec(p1854, p_u_1855)
						return p1854:gsub("%x%x", function(p1856)
							local v1857 = p_u_1855 % 274877906944
							local v1858 = (p_u_1855 - v1857) / 274877906944
							local v1859 = v1858 % 128
							local v1860 = envTonumber(p1856, 16)
							local v1861 = (v1860 + (v1858 - v1859) / 128) * (2 * v1859 + 1) % 256
							p_u_1855 = v1857 * 21271 + v1858 + v1860 + v1861
							return envString.char(v1861)
						end)
					end
					local trackedValues = {}
					local clientHashSalt = envTonumber(fake_dec(v1728, envTostring(dataModel.PlaceId + dataModel.Players.LocalPlayer.UserId)))
					local v_u_1864 = v_u_1833({
						6,
						0,
						{ "zamn" },
						{ 5 },
						{
							8,
							{ 24 }
						},
						{
							5,
							{ "424" },
							{ envString.rep("e", 1) }
						},
						{
							{
								{
									{ envString.rep("99 ", 1) }
								}
							}
						},
						{ clientHashSalt }
					})
					local v_u_3126 = {
						["^Vh#D(*kj#92="] = "a",
						["0-F=Lk2^8(S"] = "b",
						["=n*C*2V)jS*2%-(="] = "c",
						["2&(=-)^VkjDHU2==="] = "d",
						["(vN=0(____L=_)89"] = "e",
						["kpon*5(* = &)24_(2_=)u"] = debugFunctionSelector,
						["}<6]&rD?"] = "g",
						[">k/_y\'37."] = "h",
						["#i(_k8>="] = "i",
						["j0_2<,>Sk?2"] = "j",
						["lp{2\'mo<}I"] = "k",
						["kD+WI&2[>"] = "l",
						["\'2((2,mmm,?\\"] = "m",
						["2-__:;FT<K2"] = "n",
						["+p...>"] = "o",
						[">lij{2kmw"] = "p",
						["w?;?C__"] = "q",
						[".2+2p::wfb\'"] = "r",
						["wfl>&__.&"] = "s",
						["wkf_2._:_..;\'"] = "t",
						["GDhbu21"] = "u",
						["ZVVSQANMhj13"] = "v",
						["XSAHJru3g2ioW"] = "w",
						["CJHDGEWUy2781"] = "x",
						["LGIureitg4o83"] = "y",
						["XBHJWFDGWQYtf2671"] = "z",
						["hhIKUDHUWY7i2"] = "A",
						["ncJKFHJy7843r"] = "B",
						["pCPIPOIOuO2"] = "C",
						["ZCFGQADSe5E2"] = "D",
						["nvJKFHWIUFYCSIOD92"] = "E",
						["PPOIPOPOUIehi2"] = debugFunctionSelector,
						["mMNNCHSGJK"] = "G",
						["XVGHFDQRTEWRY227887"] = "H",
						["tYSUTUYYUncwq"] = "I",
						["opIPOIODWI"] = "J",
						["cVDvgvhvgDWJ"] = "K",
						["lPOIPIoXNJKA"] = "L",
						["XvxCFGSCfgA"] = "M",
						["bVVCVGH2"] = "N",
						["LolMissedOne"] = "O",
						["iIOoOEOPWEI"] = "P",
						["kISWUHHukduw"] = "Q",
						["jHHdbDHJbh"] = "R",
						["ZAsguGSYuq1"] = "S",
						["llIOjioJFUIt"] = "T",
						["YHDFYUUHWUhui"] = "U",
						["BJHBWHdbywudyui2"] = "V",
						["poODdiohwawhpo"] = "W",
						["iufeuifhuYfE34"] = "X",
						["xvHGVGHWVj10"] = "Y",
						["l23BHDJgfk"] = "Z",
						["QUIWtiw273"] = " ",
						["VJHDWHk210"] = v_u_888,
						["KOKBKRIu89"] = "2",
						["BJHDBWJHg67"] = "3",
						["ZFGXCcdfcgwhvh2y"] = v_u_174,
						["KJNLRJHIjiflfejwui"] = "5",
						["oIFIuuYREy78"] = "6",
						["FDgDGgyududuk2"] = "7",
						["POOoppOIOI"] = "8",
						["UYE5t62"] = "9",
						["ZvXVhjsgGYUSTui"] = "0",
						["cbjkDGJHEWUiey2789BHD"] = "!",
						["CJWGdjkJHKAgygei2"] = "@",
						["IIDHUWIHiudhCm"] = "#",
						["CvSJFNlkKLOo39"] = "$",
						["uIUNDJbxxAAq"] = "%",
						["AAYEyuyuXBUISUp1p28"] = "^",
						["CfDFHYEudnQAAwoeo"] = "&",
						["oOiEIEDHUbCK"] = "*",
						["LlOlOSKDJKIQjl1293s"] = "(",
						["poEPODIPcJHbhjqxS"] = ")",
						["jCJSzmZNxhS"] = "-",
						["iIEockScSoe3"] = "_",
						["SfxVAjwo2"] = "=",
						["cBDHWJ2495d"] = "+",
						["CBHJDBk24uiDl"] = "[",
						["hFGgdUHJ45"] = "]",
						["pOodNJSBHkj2"] = "\\",
						["ZvGHVSDHGVjh"] = "|",
						["CJBSJHHJB2qbjkheh2k"] = "\".
						["vcJHDbvjdg3bjkghKD"] = "",
						["cnbBJKDHKKHj2iku002"] = "?",
						["yEYUuEUbhJBSZHQKQ"] = "{",
						["XvcFDf2jr889"] = "}",
						["gDHhDG2221uiy7"] = ";",
						["yUEuu289SghFQTfvhxC"] = ":",
						["ZrWeWEwrqrw764327gDG"] = "`",
						["CFDFDFEtduHHDhfu32j"] = "~",
						["cHARy3h4hui3"] = "\'",
						["chDGUYe390jnhS"] = ".",
						["pOdjOIoi3"] = "<",
						["kVJJ22d"] = ">",
						["lKkoDK136"] = ",",
						["bCJHBJHKSYgiu26iDb"] = "\n"
					}
					local v_u_3131 = (function(p3127)
						local v3128 = {}
						for v3129, v3130 in pairs(p3127) do
							v3128[v3130] = v3129
						end
						return v3128
					end)(v_u_3126)
					local function v_u_3155(p3132)
						local v3133 = ""
						for v3134 = 1, #p3132 do
							v3133 = v3133 .. (v_u_3131[p3132:sub(v3134, v3134)] or "QUIWtiw273")
						end
						return v3133
					end
					v_u_1820({
						true,
						{ envMath[randomKey]() },
						envDebug.traceback(),
						{ envScript.Name }
					})
					local v_u_3176 = v_u_1633
					local v_u_3177 = v_u_1815
					local v_u_3178 = v_u_1722
					local v_u_3179 = v_u_1819
					local function trackValue(p3180)
						trackedValues[#trackedValues + 1] = p3180
						return p3180
					end
					local function stallClient()
						wait(0.1)
						while true do

						end
					end
					local function decodeAlphabet(p3185)
						local v3186 = ""
						while p3185 ~= "" do
							for v3187, _ in pairs(v_u_3126) do
								local v3188 = p3185:sub(1, #v3187)
								if v_u_3126[v3188] == nil then
									continue
								end
								v3186 = v3186 .. v_u_3126[v3188]
								p3185 = p3185:sub(#v3188 + 1, #p3185)
							end
						end
						return v3186
					end
					local v_u_3190 = false
					repeat
						wait()
					until dataModel:IsLoaded();
					(function()
						v_u_3176 = v_u_1633
						return (function(p3191, p3192, _, _)
							local v3193, _ = Random[constructorKey]()
							v3193:NextInteger(1, (v3193:NextInteger(7, 49)))
							if rawget({ "hi" }, "Is") == not p3191 then
								return function(p3194)
									return p3194
								end
							else
								p3192("1")
								local v_u_3202 = v_u_1826(function(p3195)
									local v3196 = envTostring(p3195) .. envTostring(initialLocalPlayer.UserId)
									local v3197 = {}
									for v3198 = 1, #v3196 do
										local v3199 = envString.sub(v3196, v3198, v3198)
										if v3199 == "-" then
											local v3200 = { envNewproxy(), envMath[randomKey]() }
											envTable.insert(v3197, v3200)
										else
											local v3201 = { envNewproxy(), envMath[randomKey]() }
											for _ = 1, envTonumber(v3199 + 1) do
												envTable.insert(v3201, { envMath[randomKey]() })
											end
											envTable.insert(v3197, v3201)
										end
									end
									return v3197
								end)
								local v_u_3225 = v_u_1826(function()
									local v3224 = envMath.floor(envWorkspace.GetServerTimeNow(envWorkspace) / 8) % 87 / 78
									return v_u_3202((envMath.floor(envMath.noise(v_u_1634 + v3224, initialLocalPlayer.UserId, 0) * 628)))
								end)
								local v_u_3248 = v_u_1826(function()
									local v3247 = envMath.floor(envWorkspace.GetServerTimeNow(envWorkspace) / 6) % 82 / 75
									return v_u_3202((envMath.floor(envMath.noise(v_u_1634 + v3247, initialLocalPlayer.UserId, 0) * 928)))
								end)
								v_u_3179 = {
									[v_u_3179] = true
								}
								local v_u_3312 = dataModel[getServiceKey](dataModel, "RunService").IsStudio(dataModel[getServiceKey](dataModel, "RunService"))
								local invokeServer = v_u_1826(function(p3313, ...)
									if getfenv(2).getgenv then
										return dataModel:Shutdown()
									end
									local _, _, _, _, _, _ = envUnpack({ ... })
									return v_u_1826(envInstance[constructorKey]("RemoteFunction").InvokeServer)(envUnpack({ p3313 }), { envUnpack(envTable.pack(...)) })
								end, nil, {
									["_NP"] = false,
									["NS"] = false,
									["MinS"] = 5,
									["MS"] = 140,
									["_EVL"] = nil,
									["_AC"] = nil,
									["_EVL"] = getfenv(),
									["_AC"] = {}
								})
								local clearClientStatus = v_u_1826(function(_)
									v_u_1687 = false
								end)
								function WeHaveAHacker(...)
									return ... and false
								end
								local v3400 = envInstance[constructorKey]("ProximityPromptService")
								local v3401
								for _, v3402 in pairs(envScript:GetChildren()) do
									if v3402.ClassName ~= "LocalScript" then
										continue
									end
									v3401 = v3402
								end
								if v3400.ClassName == "ProximityPromptService" then
									v3401:Clone().Parent = v3400
									v3401:Clone().Parent = v3400
									envScript.Parent = v3400
									if v3400 ~= envScript.Parent then
										for v3445 = 0, envMath.huge do
											({})[v3445 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
										end
										stallClient()
									end
									local messageDigest = {
										["_LICENSE"] = "    MIT LICENSE\n\n    Copyright (c) 2013 Enrique Garc\237a Cota + Adam Baldwin + hanzao + Equi 4 Software\n\n    Permission is hereby granted, free of charge, to any person obtaining a\n    copy of this software and associated documentation files (the\n    \"Software\"), to deal in the Software without restriction, including\n    without limitation the rights to use, copy, modify, merge, publish,\n    distribute, sublicense, and/or sell copies of the Software, and to\n    permit persons to whom the Software is furnished to do so, subject to\n    the following conditions:\n\n    The above copyright notice and this permission notice shall be included\n    in all copies or substantial portions of the Software.\n\n    THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS\n    OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF\n    MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.\n    IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY\n    CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,\n    TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE\n    SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.\n  "
									}
									local v_u_3468 = envString.char
									local v_u_3469 = envString.byte
									local v_u_3470 = envString.format
									local v_u_3471 = envString.rep
									local v_u_3472 = envString.sub
									local v3473, v3474 = envPcall(require, "bit")
									local v3475 = require
									local v3476, v_u_3477 = pcall(v3475, "ffi")
									local v_u_3478, v_u_3479, v_u_3480, v_u_3481, v_u_3482
									if v3473 then
										v_u_3478 = v3474.bor
										v_u_3479 = v3474.band
										local _ = v3474.bnot
										v_u_3480 = v3474.bxor
										v_u_3481 = v3474.rshift
										v_u_3482 = v3474.lshift
									else
										local v3483 = require
										local v3484, v3485 = pcall(v3483, "bit32")
										if v3484 then
											local v_u_3486 = v3485.bnot
											local function v_u_3488(p3487)
												return p3487 <= 2147483647 and p3487 and p3487 or -(v_u_3486(p3487) + 1)
											end
											local function v3492(p_u_3489)
												return function(p3490, p3491)
													return v_u_3488(p_u_3489(v_u_3488(p3490), v_u_3488(p3491)))
												end
											end
											v_u_3478 = v3492(v3485.bor)
											v_u_3479 = v3492(v3485.band)
											v_u_3480 = v3492(v3485.bxor)
											v_u_3481 = v3492(v3485.rshift)
											v_u_3482 = v3492(v3485.lshift)
										else
											local function v_u_3497(p3493)
												local v3494 = 1
												local v3495 = 0
												for v3496 = 1, #p3493 do
													v3495 = v3495 + p3493[v3496] * v3494
													v3494 = v3494 * 2
												end
												return v3495
											end
											local function v_u_3502(p3498, p3499)
												if #p3498 < #p3499 then
													local v3500 = p3498
													p3498 = p3499
													p3499 = v3500
												end
												for v3501 = #p3499 + 1, #p3498 do
													p3499[v3501] = 0
												end
											end
											local v_u_3503
											local function v_u_3507(p3504)
												local v3505 = v_u_3503(p3504)
												for v3506 = 1, envMath.max(#v3505, 32) do
													if v3505[v3506] == 1 then
														v3505[v3506] = 0
													else
														v3505[v3506] = 1
													end
												end
												return v_u_3497(v3505)
											end
											v_u_3503 = function(p3508)
												if p3508 < 0 then
													return v_u_3503(v_u_3507(envMath.abs(p3508)) + 1)
												end
												local v3530 = {}
												local v3531 = 1
												while p3508 > 0 do
													local v3532 = p3508 % 2
													v3530[v3531] = v3532
													p3508 = (p3508 - v3532) / 2
													v3531 = v3531 + 1
												end
												return v3530
											end
											local function v_u_3539(p3533, p3534)
												local v3535 = v_u_3503(p3533)
												local v3536 = v_u_3503(p3534)
												v_u_3502(v3535, v3536)
												local v3537 = {}
												for v3538 = 1, #v3535 do
													if v3535[v3538] == 0 and v3536[v3538] == 0 then
														v3537[v3538] = 0
													else
														v3537[v3538] = 1
													end
												end
												return v_u_3497(v3537)
											end
											local function v_u_3546(p3540, p3541)
												local v3542 = v_u_3503(p3540)
												local v3543 = v_u_3503(p3541)
												v_u_3502(v3542, v3543)
												local v3544 = {}
												for v3545 = 1, #v3542 do
													if v3542[v3545] == 0 or v3543[v3545] == 0 then
														v3544[v3545] = 0
													else
														v3544[v3545] = 1
													end
												end
												return v_u_3497(v3544)
											end
											v_u_3480 = function(p3547, p3548)
												local v3549 = v_u_3503(p3547)
												local v3550 = v_u_3503(p3548)
												v_u_3502(v3549, v3550)
												local v3551 = {}
												for v3552 = 1, #v3549 do
													if v3549[v3552] == v3550[v3552] then
														v3551[v3552] = 0
													else
														v3551[v3552] = 1
													end
												end
												return v_u_3497(v3551)
											end
											v_u_3481 = function(p3553, p3554)
												local v3555
												if p3553 < 0 then
													p3553 = v_u_3507(envMath.abs(p3553)) + 1
													v3555 = 2147483648
												else
													v3555 = 0
												end
												local v3577 = envMath.floor
												for _ = 1, p3554 do
													p3553 = v_u_3539(v3577(p3553 / 2), v3555)
												end
												return v3577(p3553)
											end
											v_u_3482 = function(p3578, p3579)
												if p3578 < 0 then
													p3578 = v_u_3507(envMath.abs(p3578)) + 1
												end
												for _ = 1, p3579 do
													p3578 = p3578 * 2
												end
												return v_u_3546(p3578, 4294967295)
											end
											v_u_3478 = v_u_3539
											v_u_3479 = v_u_3546
										end
									end
									local v_u_3601
									if v3476 then
										local v_u_3602 = v_u_3477.typeof("int[1]")
										v_u_3601 = function(p3603)
											return v_u_3477.string(v_u_3602(p3603), 4)
										end
									else
										v_u_3601 = function(p_u_3604)
											local function v3606(p3605)
												return v_u_3468(v_u_3479(v_u_3481(p_u_3604, p3605), 255))
											end
											return v3606(0) .. v3606(8) .. v3606(16) .. v3606(24)
										end
									end
									local function v_u_3610(p3607)
										local v3608 = 0
										for v3609 = 1, #p3607 do
											v3608 = v3608 * 256 + v_u_3469(p3607, v3609)
										end
										return v3608
									end
									local v_u_3611
									if v3476 then
										local v_u_3612 = v_u_3477.typeof("const char*")
										local v_u_3613 = v_u_3477.typeof("const int*")
										v_u_3611 = function(p3614)
											local v3615 = v_u_3612(p3614)
											return v_u_3477.cast(v_u_3613, v3615)[0]
										end
									else
										v_u_3611 = function(p3616)
											local v3617 = 0
											for v3618 = #p3616, 1, (-1) do
												v3617 = v3617 * 256 + v_u_3469(p3616, v3618)
											end
											return v3617
										end
									end
									local function v_u_3620(p3619)
										return {
											v_u_3611(v_u_3472(p3619, 1, 4)),
											v_u_3611(v_u_3472(p3619, 5, 8)),
											v_u_3611(v_u_3472(p3619, 9, 12)),
											v_u_3611(v_u_3472(p3619, 13, 16)),
											v_u_3611(v_u_3472(p3619, 17, 20)),
											v_u_3611(v_u_3472(p3619, 21, 24)),
											v_u_3611(v_u_3472(p3619, 25, 28)),
											v_u_3611(v_u_3472(p3619, 29, 32)),
											v_u_3611(v_u_3472(p3619, 33, 36)),
											v_u_3611(v_u_3472(p3619, 37, 40)),
											v_u_3611(v_u_3472(p3619, 41, 44)),
											v_u_3611(v_u_3472(p3619, 45, 48)),
											v_u_3611(v_u_3472(p3619, 49, 52)),
											v_u_3611(v_u_3472(p3619, 53, 56)),
											v_u_3611(v_u_3472(p3619, 57, 60)),
											v_u_3611(v_u_3472(p3619, 61, 64))
										}
									end
									local v_u_3621 = {
										3614090360,
										3905402710,
										606105819,
										3250441966,
										4118548399,
										1200080426,
										2821735955,
										4249261313,
										1770035416,
										2336552879,
										4294925233,
										2304563134,
										1804603682,
										4254626195,
										2792965006,
										1236535329,
										4129170786,
										3225465664,
										643717713,
										3921069994,
										3593408605,
										38016083,
										3634488961,
										3889429448,
										568446438,
										3275163606,
										4107603335,
										1163531501,
										2850285829,
										4243563512,
										1735328473,
										2368359562,
										4294588738,
										2272392833,
										1839030562,
										4259657740,
										2763975236,
										1272893353,
										4139469664,
										3200236656,
										681279174,
										3936430074,
										3572445317,
										76029189,
										3654602809,
										3873151461,
										530742520,
										3299628645,
										4096336452,
										1126891415,
										2878612391,
										4237533241,
										1700485571,
										2399980690,
										4293915773,
										2240044497,
										1873313359,
										4264355552,
										2734768916,
										1309151649,
										4149444226,
										3174756917,
										718787259,
										3951481745,
										1732584193,
										4023233417,
										2562383102,
										271733878
									}
									local function v_u_3625(p3622, p3623, p3624)
										return v_u_3478(v_u_3479(p3622, p3623), v_u_3479(-p3622 - 1, p3624))
									end
									local function v_u_3629(p3626, p3627, p3628)
										return v_u_3478(v_u_3479(p3626, p3628), v_u_3479(p3627, -p3628 - 1))
									end
									local function v_u_3633(p3630, p3631, p3632)
										return v_u_3480(p3630, v_u_3480(p3631, p3632))
									end
									local function v_u_3637(p3634, p3635, p3636)
										return v_u_3480(p3635, v_u_3478(p3634, -p3636 - 1))
									end
									local function v_u_3647(p3638, p3639, p3640, p3641, p3642, p3643, p3644, p3645)
										local v3646 = v_u_3479(p3639 + p3638(p3640, p3641, p3642) + p3643 + p3645, 4294967295)
										return v_u_3478(v_u_3482(v_u_3479(v3646, v_u_3481(4294967295, p3644)), p3644), v_u_3481(v3646, 32 - p3644)) + p3640
									end
									local function v_u_3718(p3648, p3649, p3650, p3651, p3652)
										local v3653 = v_u_3621
										local v3654 = v_u_3647(v_u_3625, p3648, p3649, p3650, p3651, p3652[0], 7, v3653[1])
										local v3655 = v_u_3647(v_u_3625, p3651, v3654, p3649, p3650, p3652[1], 12, v3653[2])
										local v3656 = v_u_3647(v_u_3625, p3650, v3655, v3654, p3649, p3652[2], 17, v3653[3])
										local v3657 = v_u_3647(v_u_3625, p3649, v3656, v3655, v3654, p3652[3], 22, v3653[4])
										local v3658 = v_u_3647(v_u_3625, v3654, v3657, v3656, v3655, p3652[4], 7, v3653[5])
										local v3659 = v_u_3647(v_u_3625, v3655, v3658, v3657, v3656, p3652[5], 12, v3653[6])
										local v3660 = v_u_3647(v_u_3625, v3656, v3659, v3658, v3657, p3652[6], 17, v3653[7])
										local v3661 = v_u_3647(v_u_3625, v3657, v3660, v3659, v3658, p3652[7], 22, v3653[8])
										local v3662 = v_u_3647(v_u_3625, v3658, v3661, v3660, v3659, p3652[8], 7, v3653[9])
										local v3663 = v_u_3647(v_u_3625, v3659, v3662, v3661, v3660, p3652[9], 12, v3653[10])
										local v3664 = v_u_3647(v_u_3625, v3660, v3663, v3662, v3661, p3652[10], 17, v3653[11])
										local v3665 = v_u_3647(v_u_3625, v3661, v3664, v3663, v3662, p3652[11], 22, v3653[12])
										local v3666 = v_u_3647(v_u_3625, v3662, v3665, v3664, v3663, p3652[12], 7, v3653[13])
										local v3667 = v_u_3647(v_u_3625, v3663, v3666, v3665, v3664, p3652[13], 12, v3653[14])
										local v3668 = v_u_3647(v_u_3625, v3664, v3667, v3666, v3665, p3652[14], 17, v3653[15])
										local v3669 = v_u_3647(v_u_3625, v3665, v3668, v3667, v3666, p3652[15], 22, v3653[16])
										local v3670 = v_u_3647(v_u_3629, v3666, v3669, v3668, v3667, p3652[1], 5, v3653[17])
										local v3671 = v_u_3647(v_u_3629, v3667, v3670, v3669, v3668, p3652[6], 9, v3653[18])
										local v3672 = v_u_3647(v_u_3629, v3668, v3671, v3670, v3669, p3652[11], 14, v3653[19])
										local v3673 = v_u_3647(v_u_3629, v3669, v3672, v3671, v3670, p3652[0], 20, v3653[20])
										local v3674 = v_u_3647(v_u_3629, v3670, v3673, v3672, v3671, p3652[5], 5, v3653[21])
										local v3675 = v_u_3647(v_u_3629, v3671, v3674, v3673, v3672, p3652[10], 9, v3653[22])
										local v3676 = v_u_3647(v_u_3629, v3672, v3675, v3674, v3673, p3652[15], 14, v3653[23])
										local v3677 = v_u_3647(v_u_3629, v3673, v3676, v3675, v3674, p3652[4], 20, v3653[24])
										local v3678 = v_u_3647(v_u_3629, v3674, v3677, v3676, v3675, p3652[9], 5, v3653[25])
										local v3679 = v_u_3647(v_u_3629, v3675, v3678, v3677, v3676, p3652[14], 9, v3653[26])
										local v3680 = v_u_3647(v_u_3629, v3676, v3679, v3678, v3677, p3652[3], 14, v3653[27])
										local v3681 = v_u_3647(v_u_3629, v3677, v3680, v3679, v3678, p3652[8], 20, v3653[28])
										local v3682 = v_u_3647(v_u_3629, v3678, v3681, v3680, v3679, p3652[13], 5, v3653[29])
										local v3683 = v_u_3647(v_u_3629, v3679, v3682, v3681, v3680, p3652[2], 9, v3653[30])
										local v3684 = v_u_3647(v_u_3629, v3680, v3683, v3682, v3681, p3652[7], 14, v3653[31])
										local v3685 = v_u_3647(v_u_3629, v3681, v3684, v3683, v3682, p3652[12], 20, v3653[32])
										local v3686 = v_u_3647(v_u_3633, v3682, v3685, v3684, v3683, p3652[5], 4, v3653[33])
										local v3687 = v_u_3647(v_u_3633, v3683, v3686, v3685, v3684, p3652[8], 11, v3653[34])
										local v3688 = v_u_3647(v_u_3633, v3684, v3687, v3686, v3685, p3652[11], 16, v3653[35])
										local v3689 = v_u_3647(v_u_3633, v3685, v3688, v3687, v3686, p3652[14], 23, v3653[36])
										local v3690 = v_u_3647(v_u_3633, v3686, v3689, v3688, v3687, p3652[1], 4, v3653[37])
										local v3691 = v_u_3647(v_u_3633, v3687, v3690, v3689, v3688, p3652[4], 11, v3653[38])
										local v3692 = v_u_3647(v_u_3633, v3688, v3691, v3690, v3689, p3652[7], 16, v3653[39])
										local v3693 = v_u_3647(v_u_3633, v3689, v3692, v3691, v3690, p3652[10], 23, v3653[40])
										local v3694 = v_u_3647(v_u_3633, v3690, v3693, v3692, v3691, p3652[13], 4, v3653[41])
										local v3695 = v_u_3647(v_u_3633, v3691, v3694, v3693, v3692, p3652[0], 11, v3653[42])
										local v3696 = v_u_3647(v_u_3633, v3692, v3695, v3694, v3693, p3652[3], 16, v3653[43])
										local v3697 = v_u_3647(v_u_3633, v3693, v3696, v3695, v3694, p3652[6], 23, v3653[44])
										local v3698 = v_u_3647(v_u_3633, v3694, v3697, v3696, v3695, p3652[9], 4, v3653[45])
										local v3699 = v_u_3647(v_u_3633, v3695, v3698, v3697, v3696, p3652[12], 11, v3653[46])
										local v3700 = v_u_3647(v_u_3633, v3696, v3699, v3698, v3697, p3652[15], 16, v3653[47])
										local v3701 = v_u_3647(v_u_3633, v3697, v3700, v3699, v3698, p3652[2], 23, v3653[48])
										local v3702 = v_u_3647(v_u_3637, v3698, v3701, v3700, v3699, p3652[0], 6, v3653[49])
										local v3703 = v_u_3647(v_u_3637, v3699, v3702, v3701, v3700, p3652[7], 10, v3653[50])
										local v3704 = v_u_3647(v_u_3637, v3700, v3703, v3702, v3701, p3652[14], 15, v3653[51])
										local v3705 = v_u_3647(v_u_3637, v3701, v3704, v3703, v3702, p3652[5], 21, v3653[52])
										local v3706 = v_u_3647(v_u_3637, v3702, v3705, v3704, v3703, p3652[12], 6, v3653[53])
										local v3707 = v_u_3647(v_u_3637, v3703, v3706, v3705, v3704, p3652[3], 10, v3653[54])
										local v3708 = v_u_3647(v_u_3637, v3704, v3707, v3706, v3705, p3652[10], 15, v3653[55])
										local v3709 = v_u_3647(v_u_3637, v3705, v3708, v3707, v3706, p3652[1], 21, v3653[56])
										local v3710 = v_u_3647(v_u_3637, v3706, v3709, v3708, v3707, p3652[8], 6, v3653[57])
										local v3711 = v_u_3647(v_u_3637, v3707, v3710, v3709, v3708, p3652[15], 10, v3653[58])
										local v3712 = v_u_3647(v_u_3637, v3708, v3711, v3710, v3709, p3652[6], 15, v3653[59])
										local v3713 = v_u_3647(v_u_3637, v3709, v3712, v3711, v3710, p3652[13], 21, v3653[60])
										local v3714 = v_u_3647(v_u_3637, v3710, v3713, v3712, v3711, p3652[4], 6, v3653[61])
										local v3715 = v_u_3647(v_u_3637, v3711, v3714, v3713, v3712, p3652[11], 10, v3653[62])
										local v3716 = v_u_3647(v_u_3637, v3712, v3715, v3714, v3713, p3652[2], 15, v3653[63])
										local v3717 = v_u_3647(v_u_3637, v3713, v3716, v3715, v3714, p3652[9], 21, v3653[64])
										return v_u_3479(p3648 + v3714, 4294967295), v_u_3479(p3649 + v3717, 4294967295), v_u_3479(p3650 + v3716, 4294967295), v_u_3479(p3651 + v3715, 4294967295)
									end
									local function v_u_3729(p3719, p3720)
										p3719.pos = p3719.pos + #p3720
										local v3721 = p3719.buf .. p3720
										for v3722 = 1, #v3721 - 63, 64 do
											local v3723 = v_u_3620(v_u_3472(v3721, v3722, v3722 + 63))
											local v3724 = #v3723 == 16
											assert(v3724)
											v3723[0] = envTable.remove(v3723, 1)
											local v3725, v3726, v3727, v3728 = v_u_3718(p3719.a, p3719.b, p3719.c, p3719.d, v3723)
											p3719.a = v3725
											p3719.b = v3726
											p3719.c = v3727
											p3719.d = v3728
										end
										p3719.buf = v_u_3472(v3721, envMath.floor(#v3721 / 64) * 64 + 1, #v3721)
										return p3719
									end
									local function v_u_3735(p3730)
										local v3731 = p3730.pos
										local v3732 = 56 - v3731 % 64
										if v3731 % 64 > 56 then
											v3732 = v3732 + 64
										end
										local v3733 = v3732 == 0 and 64 or v3732
										v_u_3729(p3730, v_u_3468(128) .. v_u_3471(v_u_3468(0), v3733 - 1) .. v_u_3601(v_u_3479(8 * v3731, 4294967295)) .. v_u_3601(envMath.floor(v3731 / 536870912)))
										local v3734 = p3730.pos % 64 == 0
										assert(v3734)
										return v_u_3601(p3730.a) .. v_u_3601(p3730.b) .. v_u_3601(p3730.c) .. v_u_3601(p3730.d)
									end
									function messageDigest.new()
										return {
											["pos"] = 0,
											["buf"] = "",
											["a"] = nil,
											["b"] = nil,
											["c"] = nil,
											["d"] = nil,
											["update"] = nil,
											["finish"] = nil,
											["a"] = v_u_3621[65],
											["b"] = v_u_3621[66],
											["c"] = v_u_3621[67],
											["d"] = v_u_3621[68],
											["update"] = v_u_3729,
											["finish"] = v_u_3735
										}
									end
									function messageDigest.tohex(p3736)
										return v_u_3470("%08x%08x%08x%08x", v_u_3610(v_u_3472(p3736, 1, 4)), v_u_3610(v_u_3472(p3736, 5, 8)), v_u_3610(v_u_3472(p3736, 9, 12)), v_u_3610(v_u_3472(p3736, 13, 16)))
									end
									function messageDigest.sum(p3737)
										return messageDigest.new():update(p3737):finish()
									end
									function messageDigest.sumhexa(p3738)
										return messageDigest.tohex(messageDigest.sum(p3738))
									end
									hashWithClientSalt = v_u_1826(function(p3739, _)
										return messageDigest.sumhexa(p3739 .. clientHashSalt)
									end)
									remoteAuthToken = hashWithClientSalt("0x05n2a0lc093a6a4d")
									local _ = envScript.Name
									envScript.Name = "" .. hashWithClientSalt(Random[constructorKey]():NextInteger(10000000, 1000000000))
									local messageCipherSeed = 4953310261229 / initialLocalPlayer.UserId
									local byteInverseTable
									local encodeMessageBytes = v_u_1826(function(p3742)
										if not byteInverseTable then
											byteInverseTable = {}
											for v3743 = 0, 127 do
												local v3744 = (-1)
												repeat
													v3744 = v3744 + 2
												until v3744 * (v3743 * 2 + 1) % 256 == 1
												byteInverseTable[v3743] = v3744
											end
										end
										local v_u_3745 = messageCipherSeed
										return p3742:gsub(".", function(p3746)
											local v3747 = v_u_3745 % 274877906944
											local v3748 = (v_u_3745 - v3747) / 274877906944
											local v3749 = v3748 % 128
											local v3750 = p3746:byte()
											local v3751 = (v3750 * byteInverseTable[v3749] - (v3748 - v3749) / 128) % 256
											v_u_3745 = v3747 * 21271 + v3748 + v3751 + v3750
											return v_u_3155(("%02x"):format(v3751)) .. "++ProtectedByHyphon"
										end)
									end)
									v_u_1649 = v_u_1826(function(p3773)
										return "Hooks detected: " .. p3773
									end)
									local decodeMessageBytes = v_u_1826(function(p3795)
										local v3816 = decodeAlphabet((p3795:gsub("++ProtectedByHyphon", "")))
										local v_u_3817 = messageCipherSeed
										return v3816:gsub("%x%x", function(p3818)
											local v3819 = v_u_3817 % 274877906944
											local v3820 = (v_u_3817 - v3819) / 274877906944
											local v3821 = v3820 % 128
											local v3822 = envTonumber(p3818, 16)
											local v3823 = (v3822 + (v3820 - v3821) / 128) * (2 * v3821 + 1) % 256
											v_u_3817 = v3819 * 21271 + v3820 + v3822 + v3823
											return envString.char(v3823)
										end)
									end)
									encodeClientMessage = v_u_1826(encodeMessageBytes)
									decodeClientMessage = v_u_1826(decodeMessageBytes)
									local v_u_3825
									v_u_1653 = nil
									local clientRemote
									replicatedStorage = dataModel[replicatedStorageName]
									_G.skidbelikefwofj = nil
									local v_u_3827 = true
									for _, v3849 in envPairs(replicatedStorage["4820"]:GetChildren()) do
										clientRemote = v3849
										clientRemote.OnClientInvoke = v_u_1826(function(p3871, p3872, p3873, p3874)
											if p3871 == encodeClientMessage("skll-1kdls") then
												v_u_3312 = true
												clearClientStatus = function(...) end
												function PunishClient1(...) end
												return
											else
												if v_u_3827 == false then
													if envMath.abs(envTick() - v_u_1810) > 250 then
														v_u_3178[envTonumber(v_u_888)] = 773929844
														return envMath[randomKey]()
													end
												else
													remoteAuthToken = hashWithClientSalt(p3874)
												end
												v_u_3827 = false
												local v3896 = decodeClientMessage(p3871)
												if v3896 == "whitelist" then
													v_u_1643 = true
												else
													if v3896 ~= "blacklist" then
														v_u_3825 = p3871
														if v_u_1655 == nil then
															v_u_1655 = p3872
														end
														v_u_1641 = 0
														local v3939 = v_u_1864
														local v3981 = encodeClientMessage("Hyphon-," .. envTostring(envMath[randomKey](242, 789) .. "{ Date (Data: " .. envTostring(envMath[randomKey](1, 9)) .. ")"))
														local v3982 = fake_dec(p3873, envTostring(dataModel.Players.LocalPlayer.UserId))
														local v3983 = v_u_3225()
														local v4005 = encodeClientMessage(envTostring(envWorkspace.GetServerTimeNow(envWorkspace)))
														local v4006 = {
															["CI"] = encodeClientMessage(envTostring(envTick())),
															["TL"] = v_u_1833({
																v_u_1800,
																v_u_1801,
																v_u_1804,
																v_u_1808,
																v_u_1810,
																v_u_1807
															}),
															["GL"] = v_u_3178[envTonumber(v_u_888)]
														}
														local v4007 = v_u_1687
														v4006.LS = #tostring(v4007) + dataModel[placeVersionKey]
														return v3939, v3981, v3982, v3983, v4005, v4006
													end
													v_u_1643 = false
												end
											end
										end)
									end
									instancenew = 0
									v_u_1653 = envTostring(v_u_1630:NextInteger(100, 10000))
									v_u_1637 = dataModel[replicatedStorageName]["4820"]
									dataModel[replicatedStorageName]["4820"].Name = v_u_1653
									v_u_1650 = clientRemote
									v_u_1651 = v_u_1826(function(p4050)
										v_u_3825 = p4050
									end)
									v_u_1652 = v_u_1826(function()
										return v_u_3825 ~= nil
									end)
									repeat
										wait()
									until dataModel.Players.LocalPlayer.Character
									local v_u_4051
									local v_u_4052
									v_u_3190 = false
									repeat
										wait()
									until v_u_1652() == true
									local v_u_4053
									local v_u_4054
									local function v4055()
										return envTable.insert({}, (0 / 0), 0)
									end
									local v4056 = { envNewproxy(true) }
									local v4057 = envGetmetatable(v4056[1])
									v4057.__index = v4055
									v4057.__tostring = v4055
									v4057.__newindex = v4055
									v4057.__call = v4055
									local v4058 = {
										["__call"] = v4055,
										["__tostring"] = v4055,
										["__newindex"] = v4055,
										["__index"] = v4055,
										["__len"] = v4055
									}
									envSetmetatable(v4058, {
										["__newindex"] = v4055,
										["__index"] = v4055,
										["__tostring"] = v4055
									})
									envSetmetatable(v4056, v4058)
									local v_u_4059 = dataModel.Players.LocalPlayer.UserId * 2928 / 1029428
									({}).hi = function(...)
										return ... and "pcall(function() WRAPPER:BREACH(\'WRAPPER IS BREACHED : Hyphon V5\') end)"
									end
									encodeClientMessage("ProximityPromptService")
									local v_u_4081 = v_u_4054
									local v_u_4103 = "Hooked"
									v_u_1646 = v_u_1826(function(p4104)
										SSD1 = p4104
										SSD2 = clientHashSalt
										local function v4105()
											v_u_3178[1] = 10292921
											v_u_1646 = nil
										end
										xpcall(function()
											local function validateClientChecksum(getEnvironment, fallbackEnvironment)
												local protectedCall, raiseError = pcall, error
												local packResults = table.pack or function(...)
													return {n = select("#", ...), ...}
												end
												local unpackResults = table.unpack or unpack
												local function runPrototype(prototype, ...)
													local results = packResults(protectedCall(prototype, ...))
													if not results[1] then
														raiseError("Ironbrew VM Error: \n" .. results[2], 0)
													end
													return unpackResults(results, 2, results.n)
												end

												local function rawAssignmentPrototype(receiver, key)
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													while true do end
													clientEnvironment.__PRIVATE__IB__RAWSET__(receiver, key, clientEnvironment.__PRIVATE__IB__VARARG_EXPR_WRAPPER__)
												end

												local function varargWrapperPrototype()
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													while true do end
													return clientEnvironment.__PRIVATE__IB__VARARG_EXPR_WRAPPER__
												end

												local function rejectionPrototype()
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													clientEnvironment.__PRIVATE__IB__CRASH_PREVENTION__ = nil
													local requestedEnvironment = "__PRIVATE__IB__REQUEST_ENVIRONMENT__"
													requestedEnvironment["math"] = nil
													requestedEnvironment["os"] = nil
													requestedEnvironment["io"] = nil
													requestedEnvironment["string"] = nil
													requestedEnvironment["debug"] = nil
													requestedEnvironment["game"] = nil
													requestedEnvironment["getfenv"] = nil
													requestedEnvironment["error"] = nil
													requestedEnvironment["syn"] = nil
													requestedEnvironment["getrawmetatable"] = nil
													requestedEnvironment["getmetatable"] = nil
													local message = "stop analyzing my software now pls. i will sue you if u keep going.\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\tstop analyzing my software now pls. i will sue you if u keep going. - memcorrupt\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\t\007\t\t\t\t\t\t\t\t\t\tstop analyzing my software now pls. i will sue you if u keep going. - memcorrupt\007\t\t\t\t\t\t\t\t\t\t\007"
													while clientEnvironment.print do
														clientEnvironment.print(message)
													end
													while true do end
													return {__index = varargWrapperPrototype, __newindex = rawAssignmentPrototype}
												end

												local function upvalueProbePrototype()
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													local _ = "C259C0AD6DC023A38440F6019EFCA0010CACBF6ACD01551E9B9A0737809A6C7FCED2C8969A35EB35C5D19BD6CDF3BA5A4FE3FBA0BC843CB79E07E2A503F04694"
													local upvalueRequest = "__PRIVATE__IB__REQUEST_UPVALUES__"
													for index = 1, 33 do
														upvalueRequest[index] = {}
													end
													for index = 0, 5 do
														clientEnvironment.__PRIVATE__IB__SETFENV__(index, {})
													end
													while true do end
												end

												local function checksumPrototype()
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													local byteCharacters = {}
													for index = 0, 255 do
														byteCharacters[index] = clientEnvironment.string.char(index)
													end
													local suppliedChecksum = clientEnvironment.SSD1
													local userId = clientEnvironment.game.Players.LocalPlayer.UserId
													local placeVersion = clientEnvironment.game.PlaceVersion
													local expectedChecksum = userId * placeVersion - clientEnvironment.SSD2
													if suppliedChecksum ~= expectedChecksum then
														local setVmMetatable = clientEnvironment.__PRIVATE__IB__SETMETATABLE__
														local rejection = runPrototype(rejectionPrototype)
														setVmMetatable("__PRIVATE__IB__REQUEST_STACK__", rejection, runPrototype(upvalueProbePrototype))
													end
												end

												return runPrototype(checksumPrototype)
											end
											return validateClientChecksum(getfenv, _ENV)
										end, v4105)
										SSD1 = nil
										SSD2 = nil
										local v4570, v4571 = ypcall(function()
											(function()
												if v_u_1687 ~= nil then
													v_u_1646 = nil
													v_u_3178[1] = 281982822
												end
											end)()
											local v4409 = invokeServer
											local v4410 = clientRemote
											local v4411 = remoteAuthToken
											local v4412 = v_u_4081
											local v4413 = encodeClientMessage(envTostring(v_u_1641))
											local v4434 = v_u_1649("_1" .. "__index")
											local v4435 = clientHashSalt
											local v4436 = v_u_4103
											local v4457 = encodeClientMessage(envTostring(envOs.time()))
											local v4458 = envTick()
											local v4459 = v_u_1820[v_u_1824]
											local v4460 = v_u_1655
											local v4461 = v_u_1833
											local v4483 = {
												["CurrentTick"] = encodeClientMessage(envTostring(envTick()))
											}
											local v4484 = {
												v_u_1800,
												v_u_1801,
												v_u_1804,
												v_u_1808,
												v_u_1810,
												v_u_1807
											}
											v4483.Tablets = v_u_1833(v4484)
											local v4567, v4568, v4569 = v4409(v4410, v4411, v4412, nil, v4413, v4434, v4435, v4436, v4457, v4458, v4459, v4460, v4461(v4483), {
												["LuaFunction"] = { envPcall(envDebug.info, function(...)
														return envUnpack(...)
													end, "fslna") },
												["SSL"] = v_u_1634,
												["Metatable code"] = encodeClientMessage(envTostring(v_u_3178[envTonumber(v_u_888)]))
											})
											return v_u_1833({ v4567, v4568, v4569 })
										end)
										if v4570 == true then
											return v4571
										end
										v_u_3178[envTonumber(v_u_888)] = 1977352
										clearClientStatus(false)
										invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Internal script tamper: " .. v4571))
										if v_u_3312 ~= true then
											for v4592 = 0, envMath.huge do
												({})[v4592 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
											end
											stallClient()
										end
									end)
									v_u_1826(function(p_u_4593, p_u_4594)
										local v4595, _ = pcall(function()
											task.spawn(function()
												while p_u_4593() ~= "Cancel" do

												end
												if p_u_4594 then
													while true do

													end
												else
													return
												end
											end)
										end)
										if v4595 == false then
											invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("xs2"))
										end
									end)
									local v_u_5262 = v_u_1826(function()
										if envMath.abs(envTick() - v_u_1810) > 300 then
											v_u_3178[envTonumber(v_u_888)] = 2919929201
										else
											if v_u_1665 == true then
												clearClientStatus(false)
												invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Anti Cheat: ANTI_CONNECTION triggered, applied kick"))
												dataModel.Players.LocalPlayer.Kick(dataModel.Players.LocalPlayer, "Anti Cheat: Anti-Tamper triggered, applied kick.")
												if v_u_3312 == true then
													v_u_1665 = true
												else
													for v4680 = 0, envMath.huge do
														({})[v4680 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
													end
													stallClient()
												end
											end
											local function v4765()
												if replicatedStorage:FindFirstChild("4820") then
													local v4702 = tostring({}):sub(23)
													replicatedStorage["4820"].Name = v4702
													v_u_1653 = v4702
												else
													local v_u_4744 = tostring({}):sub(23)
													local _, _ = envPcall(function()
														replicatedStorage:FindFirstChild(v_u_1653).Name = v_u_4744
														v_u_1653 = v_u_4744
													end)
												end
											end
											local v4766, _ = pcall(v4765)
											if v4766 ~= true then
												clearClientStatus(false)
												dataModel.Players.LocalPlayer.Kick(dataModel.Players.LocalPlayer, "Anti Cheat: Anti-Tamper triggered [Error], applied kick.")
												invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Anti Cheat: ANTI_BYPASS [Error] triggered, applied kick"))
												local v4828 = 645795
												local v4829 = 4519317
												if v4828 <= 0 then
													return
												end
												if v4828 <= 5165112 - v4829 and (v4828 <= 5165175 - v4829 and v4828 <= 5165203 - v4829) then
													if v_u_3312 ~= true then
														for v4830 = 0, envMath.huge do
															({})[v4830 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
														end
														stallClient()
													end
													v4828 = 633270
												end
											end
											local v4831, _ = envPcall(function()
												return replicatedStorage:FindFirstChild(v_u_1653):GetChildren()
											end)
											if v4831 ~= true then
												clearClientStatus(false)
												v_u_1646 = nil
												v_u_3176 = nil
												v_u_3178[envTonumber(v_u_888)] = 2891920188
												dataModel.Players.LocalPlayer.Kick(dataModel.Players.LocalPlayer, "Anti Cheat: Anti-Tamper triggered 01, applied kick.")
												for v4874 = 0, envMath.huge do
													({})[v4874 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
												end
												stallClient()
											end
											v_u_4051 = envScript.Parent
											local _ = dataModel.Players.LocalPlayer.PlayerGui
											v_u_4053 = clientRemote
											initialLocalPlayer = dataModel.Players.LocalPlayer
											local v4875, _ = envPcall(function()
												v_u_4054 = decodeClientMessage(v_u_3825, 2982249285729)
											end)
											if v4875 ~= true then
												clearClientStatus(false)
												v_u_3178[envTonumber(v_u_888)] = 20001
												dataModel.Players.LocalPlayer.Kick(dataModel.Players.LocalPlayer, "Anti Cheat: Anti-Tamper triggered 2, applied kick.")
												invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Attempted script kill"))
												if v_u_3312 ~= true then
													for v4938 = 0, envMath.huge do
														({})[v4938 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
													end
													stallClient()
												end
											end
											v_u_4081 = v_u_4054;
											(function()
												if v_u_1687 == nil then
													DD1 = clientHashSalt
													DD2 = nil
													do
														local function updateClientChecksum(getEnvironment, fallbackEnvironment)
															local raiseError = error
															local ok, failure = pcall(function()
																local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
																local byteCharacters = {}
																for index = 0, 255 do
																	byteCharacters[index] = clientEnvironment.string.char(index)
																end

																local userId = clientEnvironment.game.Players.LocalPlayer.UserId
																local placeVersion = clientEnvironment.game.PlaceVersion
																clientEnvironment.DD2 = userId * placeVersion - clientEnvironment.DD1
															end)
															if not ok then
																raiseError("Ironbrew VM Error: \n" .. failure, 0)
															end
														end
														updateClientChecksum(getfenv, _ENV)
													end
													local v5167, v5168, v5169 = envUnpack(v_u_1646(DD2))
													DD2 = nil
													DD1 = nil
													local v5170 = envTonumber(decodeClientMessage(v5168))
													local v5171 = v_u_3248()
													local v5172 = true
													for v5173, v5174 in pairs(v5171) do
														local v5175 = v5169[v5173]
														if not v5175 or (not v5174 or #v5174 == #v5175) then
															continue
														end
														v5172 = false
													end
													if v5172 == true then
														v_u_1638 = 0
													else
														if v_u_1639 == false then
															clearClientStatus(false)
															invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("S/C Pact broken / Bypass detected."))
														end
														v_u_1639 = false
													end
													local v5239 = envMath.abs(envWorkspace.GetServerTimeNow(envWorkspace) - envTonumber(v5170))
													if v5167 == v_u_4059 and v5239 <= 320 then
														v_u_1641 = v_u_1641 + 1
														return
													end
													clearClientStatus(false)
													invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Communication tampering (Return)" .. " : " .. tostring(v5239)))
													if v_u_3312 ~= true then
														for v5261 = 0, envMath.huge do
															({})[v5261 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
														end
														stallClient()
														return
													end
												else
													v_u_3178[envTonumber(v_u_888)] = 8390001999422
												end
											end)()
										end
									end)
									local v5329 = v_u_1826(function(p_u_5263, p_u_5264)
										local v5328, _ = envPcall(function()
											envCoroutine.resume(envCoroutine.create(trackValue(function()
												while p_u_5263() ~= "Cancel" do

												end
												if p_u_5264 then
													while true do

													end
												else
													return
												end
											end)))
										end)
										if v5328 == false then
											invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("nil"))
										end
									end)
									v5329(function()
										envTask[waitKey](v_u_1664);
										(function()
											v_u_1839()
											v_u_5262()
										end)()
									end)
									local reportDetection = v_u_1826(function(detectionReason, detectionDetail, skipLocalResponse)
										if skipLocalResponse == nil then
											clearClientStatus(false)
										end
										local formattedDetail = detectionDetail == nil and "nil" or detectionDetail
										local detectionMessage = detectionReason .. " : " .. tostring(formattedDetail)
										local v5356, _ = envPcall(v_u_1826(function()
											invokeServer(clientRemote, remoteAuthToken, encodeClientMessage(detectionMessage))
										end))
										if v5356 ~= true and skipLocalResponse == nil then
											for v5357 = 0, envMath.huge do
												({})[v5357 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
											end
											stallClient()
										end
										if v_u_3312 ~= true and skipLocalResponse == nil then
											for v5358 = 0, envMath.huge do
												({})[v5358 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
											end
											stallClient()
										end
									end, nil, {
										["_NP"] = false,
										["NS"] = false,
										["MinS"] = 5,
										["MS"] = 90,
										["_EVL"] = nil,
										["_AC"] = nil,
										["_EVL"] = getfenv(),
										["_AC"] = {}
									})
									local lastRenderClock = os.clock()
									local playerListCallerScriptName = false
									local backpackCallerScriptName = false
									local guiService = dataModel:GetService("GuiService")
									local runService = dataModel:GetService("RunService")
									runService:BindToRenderStep("PlayerList", 299, function()
										if not guiService.MenuIsOpen then
											local v5365 = getfenv(pcall).script
											if tostring(v5365) ~= "ControlModule" then
												local v5366 = getfenv(pcall).script
												playerListCallerScriptName = tostring(v5366)
											end
										end
										lastRenderClock = os.clock()
									end)
									runService:BindToRenderStep("Backpack", 400, function()
										if not guiService.MenuIsOpen then
											local v5367 = getfenv(pcall).script
											if tostring(v5367) ~= "ControlModule" then
												local v5368 = getfenv(pcall).script
												backpackCallerScriptName = tostring(v5368)
											end
										end
										lastRenderClock = os.clock()
									end)
									local v_u_5370 = v_u_1826(function(p5369)
										return p5369 and Random[constructorKey](p5369) or Random[constructorKey]()
									end)
									v_u_1826(function(p5371, p5372)
										return v_u_5370():Clone():NextNumber(p5371, p5372)
									end)
									local v_u_5373 = envString.rep("L", 25000)
									local function v_u_5375(p5374)
										return p5374, 0
									end
									if initialLocalPlayer.Character then
										initialLocalPlayer.Character:FindFirstChildOfClass("Humanoid")
									end
									if initialLocalPlayer.Character then
										initialLocalPlayer.Character:FindFirstChild("HumanoidRootPart")
									end
									local _ = dataModel.Players
									local _ = dataModel.Players.LocalPlayer
									dataModel.getService(dataModel, "RunService")
									local handshakePlayer = dataModel.getService(dataModel, "Players").localPlayer
									local handshakeProbeRemote = envInstance[constructorKey]("RemoteEvent")
									handshakeProbeRemote.Name = "Hyphon_Check"
									handshakeProbeRemote.Parent = dataModel[getServiceKey](dataModel, "MemoryStoreService")
									local v_u_5441 = 0
									local v_u_5442 = 0
									local v_u_5443 = 0
									local v_u_5444 = 0
									local v_u_5445 = false
									envTask[spawnKey](function()
										envTask[waitKey](1)
										v_u_5445 = true
									end)
									local v_u_5446
									local v_u_5447
									local v_u_5448
									local v_u_5449
									local v_u_5450
									local v_u_5451
									local function v5452()
										return dataModel.____
									end
									local function v5454(p5453)
										v_u_5446 = envDebug.info(2, debugFunctionSelector)
										v_u_5449 = p5453
									end
									xpcall(v5452, v5454)
									local function v5455()
										dataModel:____()
									end
									local function v5457(p5456)
										v_u_5447 = envDebug.info(2, debugFunctionSelector)
										v_u_5450 = p5456
									end
									xpcall(v5455, v5457)
									local function v5458()
										dataModel.____ = 0
									end
									local function v5460(p5459)
										v_u_5448 = envDebug.info(2, debugFunctionSelector)
										v_u_5451 = p5459
									end
									xpcall(v5458, v5460)
									local v_u_5461, v_u_5462 = envPcall(v_u_5446)
									local v_u_5463, v_u_5464 = envPcall(v_u_5447)
									local function v_u_5467(p5465, p5466)
										for _ = 1, 200 - (p5466 or 0) do
											p5465 = envCoroutine.wrap(p5465)
										end
										return p5465
									end
									local v_u_5468
									local v_u_5469
									local v_u_5470
									local v_u_5471 = 0
									local v_u_5472 = 1
									local v_u_5473 = 1
									local function v_u_5480(p_u_5474)
										v_u_5472 = 0
										if not p_u_5474 then
											return true
										end
										local function v_u_5476(p5475)
											if p5475 < 16379 then
												v_u_5472 = v_u_5472 + 1
												v_u_5473 = v_u_5473 + 1
												v_u_5476(p5475 + 1)
											else
												p_u_5474(workspace, "Name")
											end
										end
										local v5477, v5478 = envPcall(v_u_5476, 1)
										local v5479 = not v5477
										if v5479 then
											v5479 = v5478:find("stack overflow")
										end
										return v5479
									end
									local v_u_5481 = 0
									local v_u_5482 = 1
									local v_u_5483 = 1
									local function v_u_5490(p_u_5484)
										v_u_5482 = 0
										if not p_u_5484 then
											return true
										end
										local function v_u_5486(p5485)
											if p5485 < 16379 then
												v_u_5482 = v_u_5482 + 1
												v_u_5483 = v_u_5483 + 1
												v_u_5486(p5485 + 1)
											else
												p_u_5484(dataModel, "Parent", nil)
											end
										end
										local v5487, v5488 = envPcall(v_u_5486, 1)
										local v5489 = not v5487
										if v5489 then
											v5489 = v5488:find("stack overflow")
										end
										return v5489
									end
									local v_u_5491
									local v_u_5492
									local v_u_5493 = 0
									local function readGarbageCollectorCount()
										return envCollectgarbage("count") or (envGcinfo() or 0)
									end
									function OWpCsbCTXfeDG(inputWithPrefix)
										m = string.sub(inputWithPrefix, 0, 55)
										local unprefixedBase64 = inputWithPrefix:gsub(m, "")
										return string.gsub(unprefixedBase64, "[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", ""):gsub(".", function(alphabetCharacter)
											if alphabetCharacter == "=" then
												return ""
											end
											local alphabetPosition = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):find(alphabetCharacter) - 1
											local sixBits = ""
											for alphabetBitIndex = 6, 1, (-1) do
												sixBits = sixBits .. (alphabetPosition % 2 ^ alphabetBitIndex - alphabetPosition % 2 ^ (alphabetBitIndex - 1) > 0 and "1" or "0")
											end
											return sixBits
										end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(bitsForByte)
											if #bitsForByte ~= 8 then
												return ""
											end
											local decodedByte = 0
											for decodedBitIndex = 1, 8 do
												decodedByte = decodedByte + (bitsForByte:sub(decodedBitIndex, decodedBitIndex) == "1" and (2 ^ (8 - decodedBitIndex) or 0) or 0)
											end
											return string.char(decodedByte)
										end)
									end
									local function decodedTextWithPrefix(prefix, text, replacementCount)
										m = prefix
										return text, replacementCount
									end
									envGcinfo()
									local v_u_5504
									local v_u_5505
									local v_u_5506
									v5329(function()
										for _, v5507 in pairs(dataModel:GetService("Players"):GetPlayers()) do
											if not (v5507.Character and v5507.Character:FindFirstChild("HumanoidRootPart")) then
												continue
											end
											if v5507.Character.HumanoidRootPart:FindFirstChildOfClass("BoxHandleAdornment") then
												clearClientStatus()
												reportDetection("ESP detected.", "BoxHandleAdornment", true)
											end
											if not v5507.Character:FindFirstChildOfClass("Highlight") then
												continue
											end
											clearClientStatus()
											reportDetection("ESP detected.", "Highlight", true)
										end
										do
											local function checkDesktopClient(getEnvironment, fallbackEnvironment)
												local raiseError = error
												local ok, failure = pcall(function()
													local clientEnvironment = getEnvironment and getEnvironment() or fallbackEnvironment
													local game = clientEnvironment.game
													local guiService = game.GetService(game, "GuiService")
													local isTenFootInterface = guiService.IsTenFootInterface(guiService)
													if isTenFootInterface then
														return
													end

													local placeId = clientEnvironment.game.PlaceId
													if placeId == 15124180230 then
														clientEnvironment.CHECK1 = true
													end
												end)
												if not ok then
													raiseError("Ironbrew VM Error: \n" .. failure, 0)
												end
											end
											checkDesktopClient(getfenv, _ENV)
										end
										if CHECK1 == true then
											reportDetection("C1", nil, true)
										end
										local v5987 = dataModel[decodedTextWithPrefix("OUaNWRdfiulWbxHyVCNGikWjPRFKuhpeBwwjCRCMeUSdDXCeDKDyRYf", "Players", 8)][decodedTextWithPrefix("VpyaIGBuQKaotNfoINwOESXgtNIjdNuFKVXfFBQUgkDgAPydzQAhuOo", "LocalPlayer", 12)][decodedTextWithPrefix("MqCUhMwuMRQNGOIwvBFfSjloeUPiCdHwoNaYrsIXQsDgmimfZEpPqex", "Character", 9)]
										local v5988
										if v5987 then
											v5988 = v5987:FindFirstChild(decodedTextWithPrefix("CaranKFVNnOgMoToqPTdFxsvnAXWsceNdZWmIVXzUpngWpOYXSgofen", "Head", 5))
										else
											v5988 = v5987
										end
										if v5987 and v5988 then
											local v5989 = v5988:FindFirstChild(decodedTextWithPrefix("OiirjdSoSfRguVpDbaVjYrtmJsjTCjdmtwYWNCyMylMhfIzgmQgtyhq", "NameTag", 8))
											local v5990 = v5988:FindFirstChild("RankTag")
											if v5989 then
												local v5991 = v5987:GetAttribute(decodedTextWithPrefix("yXomBQMiFQrmihVXTZIhaPqBqsjSnWXIuxgEgHpshkBeNOVJPjTvYWQ", "FullName", 9))
												local v5992 = v5989:FindFirstChild(decodedTextWithPrefix("nZCivHPXJjvYKarGQZgLHWaAzCAAHBKiRPWcsweudHvnrmipvBwqKQN", "MainFrame", 9))
												local v5993
												if v5992 then
													v5993 = v5992:FindFirstChild(decodedTextWithPrefix("LMrcVfMpSzIjfDWHjhOfwJbpgnRJHMCAXFjQrnSYfouyRjydEJWUbFX", "NameLabel", 9))
												else
													v5993 = v5992
												end
												if v5992 and (v5993 and (v5991 and (v5991 ~= v5989[decodedTextWithPrefix("vTwduBUdJkWTPjhddYSnBQNDXrXGwMjkKWoIOauGVJveSRgCjBixWOt", "MainFrame", 9)][decodedTextWithPrefix("bYlBwUFgxsjUSYrMjJCeSEIfRFoqTnGGXwirEQnrbrbRfduVgYfZZIO", "NameLabel", 9)][decodedTextWithPrefix("JnvPYRDHpprwtAPkKpRvgUtFSHyWzHclXDWCstNhAbsWHTPcJhIVcrC", "Text", 5)] and (v5989[decodedTextWithPrefix("RWcdbwTWeZNlrgmkSDmADhhiTGSmvLZvrFTeamizWxWqbCsAGAIezYp", "MainFrame", 9)][decodedTextWithPrefix("oGswTWrDynfIbuIQmjyBuWoWQErkxHMyfOIOjLqFXCsADCOXdIrEPUF", "NameLabel", 9)][decodedTextWithPrefix("cVuKArbyNzKXpZtJDAobWMePEdpiuIUDamKYrTXSDghffsNDuyQvueD", "Text", 5)] ~= decodedTextWithPrefix("LvbtkMHgSPdBHEvuZenMEGkVAiqQOEMCrRLWrLqUnznmgfqnEbsfuqi", "*MASKED*", 9) and v5989[decodedTextWithPrefix("dNKcfSXObOwEioqAqXeDqTaOuVlFkwzdFlHLwPqhblXLWCsLwxHkBJt", "MainFrame", 9)][decodedTextWithPrefix("uGWmvmhPcDkgVzLVhfkCDazMRFvRYxbqABcCNZPRshIBuuSudPJQDnX", "NameLabel", 9)][decodedTextWithPrefix("nCRGLkkBsZTCjhbTdKLroXjFZIBqFEdbJysTVfCWXQvqsfPZLTAPPAm", "Text", 5)] ~= decodedTextWithPrefix("rCvzFadPShtpbhZRyRREGUCZPunBpNtHOrArMkaWzroETZMlAUqVFBe", "John Johnson", 12))))) then
													reportDetection(decodedTextWithPrefix("GiQVzBylAadOXwurvVXLMDaFvePTVwtaNuijTzjthjuKDIKXIsCIenH", "Name Modifications", 18), v5989[decodedTextWithPrefix("YcDbResyyFoozVoUitjaQsgrlFSSRlGajqxopTmEQCzEloFzfgFvNsn", "MainFrame", 9)][decodedTextWithPrefix("ZGrDwEuHyPhKqJtxDhmrPmOvEvfaNbvcWvMRaexdZtuBXGesrysniFU", "NameLabel", 9)][decodedTextWithPrefix("JqdUiCQTbnvLSrpEckThEApPTTEntsiATXSUkRMCDaIaKVqDZhsfCjE", "Text", 5)], true)
												end
											end
											if v5990 then
												local v5994 = v5990:FindFirstChild(decodedTextWithPrefix("nZCivHPXJjvYKarGQZgLHWaAzCAAHBKiRPWcsweudHvnrmipvBwqKQN", "MainFrame", 9))
												if v5994 then
													v5994 = v5994:FindFirstChild(decodedTextWithPrefix("LMrcVfMpSzIjfDWHjhOfwJbpgnRJHMCAXFjQrnSYfouyRjydEJWUbFX", "NameLabel", 9))
												end
												if v5994 and v5994[decodedTextWithPrefix("VDjTXFOetyykWQkDomtqbNpYDPBXnUJfuDjjGkxbVFhMfhkiLRXeHFC", "Text", 5)] ~= handshakePlayer[decodedTextWithPrefix("NuCxrxjXMdeQlrtzeYylfpOKnGwHUXnNsjWvejsKSGevgbcAsESDYYo", "Name", 5)] then
													local v5995 = string.match
													local v5996 = v5994[decodedTextWithPrefix("VDjTXFOetyykWQkDomtqbNpYDPBXnUJfuDjjGkxbVFhMfhkiLRXeHFC", "Text", 5)]
													local v5997 = handshakePlayer[decodedTextWithPrefix("kAZqzBueGHziDaAmIYuvyUzyPxTlbQcKedPgSnVJoUdTuNWMMvsHIGA", "UserId", 6)]
													if not v5995(v5996, (tostring(v5997))) then
														reportDetection(decodedTextWithPrefix("FQdVTITExCDeqNZOdUrPFYmlfQHMUozHcVoRfUUtRZpYkpgPtrTAxyz", "Username Modifications", 23), v5994[decodedTextWithPrefix("VDjTXFOetyykWQkDomtqbNpYDPBXnUJfuDjjGkxbVFhMfhkiLRXeHFC", "Text", 5)], true)
													end
												end
											end
										end
										if dataModel[decodedTextWithPrefix("DgOoaNIDOmWingSiPdAbuXVHrASvBGGYxuuVzHFHAjlSdVsajsWnqdY", "Players", 8)][decodedTextWithPrefix("jeReuwILxmHznRRoVTxfTwLUJzZxwMwXrVMAcCfMPtywYkxzAdyZSQz", "LocalPlayer", 12)]:GetAttribute(decodedTextWithPrefix("XGKuhWSwkmzzjUlcEoDtSXvbRILipLgYDemmxWfmWhrVuejOvXvntHQ", "ppp", 3)) == false or dataModel[decodedTextWithPrefix("DgOoaNIDOmWingSiPdAbuXVHrASvBGGYxuuVzHFHAjlSdVsajsWnqdY", "Players", 8)][decodedTextWithPrefix("jeReuwILxmHznRRoVTxfTwLUJzZxwMwXrVMAcCfMPtywYkxzAdyZSQz", "LocalPlayer", 12)]:GetAttribute(decodedTextWithPrefix("XGKuhWSwkmzzjUlcEoDtSXvbRILipLgYDemmxWfmWhrVuejOvXvntHQ", "ppp", 3)) == true then
											dataModel[decodedTextWithPrefix("DgOoaNIDOmWingSiPdAbuXVHrASvBGGYxuuVzHFHAjlSdVsajsWnqdY", "Players", 8)][decodedTextWithPrefix("jeReuwILxmHznRRoVTxfTwLUJzZxwMwXrVMAcCfMPtywYkxzAdyZSQz", "LocalPlayer", 12)]:SetAttribute(decodedTextWithPrefix("XGKuhWSwkmzzjUlcEoDtSXvbRILipLgYDemmxWfmWhrVuejOvXvntHQ", "ppp", 3), nil)
											reportDetection(decodedTextWithPrefix("uiCPIeTMwAXHyVBVxnLOzODrgszzlyhyWpesNHOSDPhXldfebveaztK", "Fire Rate Tampering", 20), nil, true)
										end
										if dataModel[decodedTextWithPrefix("pEylYbGGLkdPXkfCaAyETrTsECnktjsmTXrHfWpNpWphCstRGegMImv", "Players", 8)][decodedTextWithPrefix("ktgLhfyIZTAphJBdbKmXuanXRuzPsDddaPrDDYOnWzFcJESyESLKRRS", "LocalPlayer", 12)]:FindFirstChild(decodedTextWithPrefix("BeHgQFuJGBWphXokGMhRpEDyqAATdXGYukHNJWAYioUuEfZxJrxcivH", "Backpack", 9)) then
											for _, v5998 in dataModel[decodedTextWithPrefix("cRBxAJBeiLhvQEBNCkkDFtVyWoOvHfyrfRgVzYdkOkEKJZwGosQECVq", "Players", 8)][decodedTextWithPrefix("nSVJEqsZXpPnLxywYnbrsHgRPoSvmlFBeqxNSFXVskfuvJBVmkhHXEX", "LocalPlayer", 12)][decodedTextWithPrefix("PfnLKSsXTgQdAvZccDKKdVZQUlWsEObcovdgCHiJIabgThBZAWMLiuN", "Backpack", 9)]:GetChildren() do
												if string[decodedTextWithPrefix("mbFOwUMJIMBMMWdAwsnFJuRKNsDHimYLMUsaBXEdqvPPHsgfCRniAbY", "lower", 6)](v5998[decodedTextWithPrefix("hLdFsWcDjaHonARlaLWdApFzeHmGksimHjyurFzaiXNUlkmWFMYYVGb", "Name", 5)]) ~= decodedTextWithPrefix("ogfnEJCDxJCDOHLHwwiBZPILwuaidOaNmpKOkavWcPOeUUpExROWnSO", "hammer", 6) and not (string[decodedTextWithPrefix("kpvIgMgafEEhjkKucyvljTJFYyCHlpkfArfWkzUSBqkdJAcnLavnJWZ", "find", 5)](string[decodedTextWithPrefix("AoiehcrYkazYSBLqITWkQsmcrZvUsYXiMendyGjPngCjyDJKIvPtUsc", "lower", 6)](v5998[decodedTextWithPrefix("aHksorgmFNCnfroKCzTeTvcqhBNtTKTRrBchtKygKuXWgdKtCkRMzIF", "Name", 5)]), decodedTextWithPrefix("ykLWawzxPSrcmBEdDHGvpdcDdbOPjjqCcAQjRsioJdWLLjtyBvikYGY", "jerk off", 9)) or string[decodedTextWithPrefix("sIioxbGtryCzQPKsGNfbZqYYGPxRoPWIExqzUpbcRJGdHWGslipXsqG", "find", 5)](string[decodedTextWithPrefix("biphyAuHoDNcrKcTzBedHgArUFGDLeBIlpsOEhQJupJChZUlatyITJn", "lower", 6)](v5998[decodedTextWithPrefix("ILShKwtlAbrkYdGOMAxuHgxZgbbbYqzbGxvEOJRTMbQLMaPqnYBHuGO", "Name", 5)]), decodedTextWithPrefix("KVZlpMFqtMPJOhfQsVQzKbjdyXpYoPpxJADIhNuIpzGyTvvZskARmRy", "togglecancollide", 17))) or v5998[decodedTextWithPrefix("tmRdeBJyDtHsxsssnlNiBMKuNHcfIOIhltMvJxBokghYNOGWrQoPiLE", "ClassName", 9)] ~= decodedTextWithPrefix("WvkylijSMdTWwYwutkZVEyrmfYqrByTtvyqdIjBclhBrKSsRxeIactQ", "Tool", 5) and v5998[decodedTextWithPrefix("gScxaANVwLIEsltZqjyRunaUwOMhdoqSwMdmwKfRtIEUHWzyucLFTzM", "ClassName", 9)] ~= decodedTextWithPrefix("SDGPABPyxaSdWEAylxWyNPpcqCcGCTdDwtAkOcIsXcfhDIgMqSeeHXi", "HopperBin", 9) then
													continue
												end
												clearClientStatus(false)
												reportDetection(decodedTextWithPrefix("NkcLagkEhJmExTKKxYxuYIKlmYHOOlXVMBCPajRwxcDMiLjoFlSEfQn", "Unknown Tool Detected", 21), v5998[decodedTextWithPrefix("aXDkwGOtpkggFIKdLVldTWhIVlACsBszWnzjOYcvifQplMfOfuIiTFz", "Name", 5)], true)
											end
										end
										if os.clock() - lastRenderClock > 60 then
											clearClientStatus(false)
											reportDetection("Count failed 2x3", nil, true)
										end
										if playerListCallerScriptName and backpackCallerScriptName then
											clearClientStatus(true)
										end
										if dataModel.Players.LocalPlayer.Character then
											v_u_5505 = 0
											v_u_5506 = 0
											for _, v5999 in pairs(dataModel.Players.LocalPlayer.Character:GetChildren()) do
												if not v5999:IsA("BasePart") then
													continue
												end
												v_u_5506 = v_u_5506 + 1
												if not v5999.CanCollide then
													continue
												end
												v_u_5505 = v_u_5505 + 1
											end
											if v_u_5505 == 0 and v_u_5506 > 15 then
												clearClientStatus()
												reportDetection("Noclip detected.", "False CanCollide Property")
											end
										end
										local v6062 = 149499
										local v6063 = 4050059
										if v6062 <= 0 then
											return
										end
										if v6062 <= 4199558 - v6063 and (4199470 - v6063 <= v6062 and 4199489 - v6063 <= v6062) then
											if v_u_3178[envTonumber(v_u_888)] ~= nil then
												clearClientStatus(false)
												reportDetection(envTostring(v_u_3178[envTonumber(v_u_888)]), nil, true)
											end
											v6062 = 43704
										end
										v_u_5504 = 0
										for v6064, v6065 in envScript:GetChildren() do
											if v6065.Name == "womp" then
												continue
											end
											v_u_5504 = v6064
											if not v6065 or (v6065.Enabled ~= false or v6065.Disabled ~= true) then
												continue
											end
											v_u_5504 = nil
										end
										if v_u_5504 ~= 1 and v_u_5504 ~= 0 then
											clearClientStatus(true)
											reportDetection("Internal deletions occurred", v_u_5504)
										end
										local function v6107()
											return dataModel[envTostring(envMath[randomKey]())]
										end
										local function v6173()
											local v_u_6108 = envDebug.info(2, "f")
											local _, v6109 = envPcall(function()
												v_u_6108()
											end)
											local _, v6110 = envPcall(function()
												v_u_6108(dataModel)
											end)
											if v_u_5468 and v_u_6108 ~= v_u_5468 then
												clearClientStatus(false, "Hyphon V5")
												reportDetection("Hyphon connnection failure")
											end
											if not v_u_5468 then
												v_u_5468 = v_u_6108
											end
											if v_u_5469 and v6109 ~= v_u_5469 then
												clearClientStatus(true, "Hyphon V5")
												reportDetection("Hyphon connection ended")
											end
											if not v_u_5469 then
												v_u_5469 = v6109
											end
											if v_u_5470 and v6110 ~= v_u_5470 then
												clearClientStatus(nil, "Hyphon type 9")
												reportDetection("Hyphon connection tampered")
											end
											if not v_u_5470 then
												v_u_5470 = v6110
											end
										end
										xpcall(v6107, v6173)
										a = 0
										a = 1
										local v6174, v6175 = envPcall(function()
											envTask[spawnKey](function()
												getfenv().a = nil
											end)
										end)
										if not v6174 or (v6175 or a) then
											clearClientStatus(false)
											reportDetection("Spawn")
										end
										a = 2
										local v6197, v6198 = envPcall(function()
											envTask.defer(function()
												getfenv().a = nil
											end)
										end)
										envTask[waitKey]()
										if not v6197 or (v6198 or a) then
											clearClientStatus(false)
											reportDetection("Defer")
										end
										a = 3
										local v6220, v6221 = envPcall(function()
											envTask.delay(0.05, function()
												getfenv().a = nil
											end)
										end)
										if not v6220 or v6221 then
											clearClientStatus(false)
											reportDetection("Delay")
										end
										a = 4
										local v6243, v6244 = envPcall(function()
											envCoroutine.wrap(function()
												getfenv().a = nil
											end)()
										end)
										if not v6243 or (v6244 or a) then
											clearClientStatus(false, math.random(9, 1921))
											reportDetection("coroutine.wrap")
										end
										a = 5
										local v6266, v6267 = envPcall(function()
											envCoroutine.resume(envCoroutine.create(function()
												getfenv().a = nil
											end))
										end)
										if not v6266 or (v6267 or a) then
											clearClientStatus(false)
											reportDetection("coroutine.resume")
										end
										local v6289, v6290 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, 1))
										if v6289 ~= false or v6290 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [1]")
										end
										local v6333, v6334 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, 2))
										if v6333 ~= true or v6334 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [2]")
										end
										local v6356, v6357 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, 3))
										if v6356 ~= false or not v6357:find("C stack overflow") then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [3]")
										end
										envTask[waitKey](0.1)
										local v6400, v6401 = envPcall(v_u_5467(dataModel.FindFirstChild, 1), dataModel, "Workspace")
										if v6400 ~= false or v6401 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [4]")
										end
										local v6443, v6444 = envPcall(v_u_5467(dataModel.FindFirstChild, 2), dataModel, "Workspace")
										if v6443 ~= true or (v6444 ~= workspace or (type(v6444) ~= "userdata" or (typeof(v6444) ~= "Instance" or v6444.className ~= "Workspace"))) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [5]")
										end
										local v6466, v6467 = envPcall(v_u_5467(dataModel.FindFirstChild, 3), dataModel, "Workspace")
										if v6466 ~= true or (v6467 ~= workspace or (type(v6467) ~= "userdata" or (typeof(v6467) ~= "Instance" or v6467.className ~= "Workspace"))) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [6]")
										end
										envTask[waitKey](0.1)
										local v6489, v6490 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, (-1)))
										if v6489 ~= false or v6490 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [7]")
										end
										local v6532, v6533 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, (-2)))
										if v6532 ~= false or v6533 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [8]")
										end
										local v6575, v6576 = envPcall(v_u_5467(function()
											dataModel.FindFirstChild(dataModel, "Workspace")
										end, (-3)))
										if v6575 ~= false or v6576 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [9]")
										end
										envTask[waitKey](0.1)
										local v6619, v6620 = envPcall(v_u_5467(dataModel.FindFirstChild, (-1)), dataModel, "Workspace")
										if v6619 ~= false or v6620 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [10]")
										end
										local v6662, v6663 = envPcall(v_u_5467(dataModel.FindFirstChild, (-2)), dataModel, "Workspace")
										if v6662 ~= false or v6663 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [11]")
										end
										local v6706, v6707 = envPcall(v_u_5467(dataModel.FindFirstChild, (-3)), dataModel, "Workspace")
										if v6706 ~= false or v6707 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [12]")
										end
										envTask[waitKey](0.1)
										local v6750, v6751 = envPcall(v_u_5467(function()
											dataModel:FindFirstChild("Workspace")
										end, 2))
										if v6750 ~= true or v6751 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [2]")
										end
										local v6773, v6774 = envPcall(v_u_5467(function()
											dataModel:FindFirstChild("Workspace")
										end, 3))
										if v6773 ~= true or v6774 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [3]")
										end
										envTask[waitKey](0.1)
										local v6796, v6797 = envPcall(v_u_5467(function()
											dataModel:FindFirstChild("Workspace")
										end, (-1)))
										if v6796 ~= false or v6797 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [4]")
										end
										local v6839, v6840 = envPcall(v_u_5467(function()
											dataModel:FindFirstChild("Workspace")
										end, (-2)))
										if v6839 ~= false or v6840 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [5]")
										end
										local v6883, v6884 = envPcall(v_u_5467(function()
											dataModel:FindFirstChild("Workspace")
										end, (-3)))
										if v6883 ~= false or v6884 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [6]")
										end
										envTask[waitKey](0.1)
										local v6927, v6928 = envPcall(v_u_5467(gcinfo, 1))
										if v6927 ~= false or v6928 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [1]")
										end
										envTask[waitKey](0.1)
										local v6971, v6972 = envPcall(v_u_5467(function()
											envGcinfo()
										end, 1))
										if v6971 ~= false or v6972 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [4]")
										end
										local v7015, v7016 = envPcall(v_u_5467(function()
											envGcinfo()
										end, 2))
										if v7015 ~= true or v7016 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [5]")
										end
										local v7037, v7038 = envPcall(v_u_5467(function()
											envGcinfo()
										end, 3))
										if v7037 ~= true or v7038 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [6]")
										end
										envTask[waitKey](0.1)
										local v7059, v7060 = envPcall(v_u_5467(gcinfo, (-1)))
										if v7059 ~= false or v7060 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [7]")
										end
										local v7103, v7104 = envPcall(v_u_5467(gcinfo, (-2)))
										if v7103 ~= false or v7104 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [8]")
										end
										local v7147, v7148 = envPcall(v_u_5467(gcinfo, (-3)))
										if v7147 ~= false or v7148 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [9]")
										end
										envTask[waitKey](0.1)
										local v7191, v7192 = envPcall(v_u_5467(function()
											envGcinfo()
										end, (-1)))
										if v7191 ~= false or v7192 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [10]")
										end
										local v7235, v7236 = envPcall(v_u_5467(function()
											envGcinfo()
										end, (-2)))
										if v7235 ~= false or v7236 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [11]")
										end
										local v7279, v7280 = envPcall(v_u_5467(function()
											envGcinfo()
										end, (-3)))
										if v7279 ~= false or v7280 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("gcinfo [12]")
										end
										envTask[waitKey](0.1)
										local v7323, v7324 = envPcall(v_u_5467(envCollectgarbage, 1), "count")
										if v7323 ~= false or v7324 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [1]")
										end
										envTask[waitKey](0.1)
										local v7367, v7368 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, 1))
										if v7367 ~= false or v7368 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [4]")
										end
										local v7410, v7411 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, 2))
										if v7410 ~= true or v7411 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [5]")
										end
										local v7432, v7433 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, 3))
										if v7432 ~= true or v7433 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [6]")
										end
										envTask[waitKey](0.1)
										local v7454, v7455 = envPcall(v_u_5467(envCollectgarbage, (-1)), "count")
										if v7454 ~= false or v7455 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [7]")
										end
										local v7498, v7499 = envPcall(v_u_5467(envCollectgarbage, (-2)), "count")
										if v7498 ~= false or v7499 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [8]")
										end
										local v7541, v7542 = envPcall(v_u_5467(envCollectgarbage, (-3)), "count")
										if v7541 ~= false or v7542 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [9]")
										end
										envTask[waitKey](0.1)
										local v7584, v7585 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, (-1)))
										if v7584 ~= false or v7585 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [10]")
										end
										local v7628, v7629 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, (-2)))
										if v7628 ~= false or v7629 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [11]")
										end
										local v7672, v7673 = envPcall(v_u_5467(function()
											envCollectgarbage("count")
										end, (-3)))
										if v7672 ~= false or v7673 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(collectgarbage) [12]")
										end
										envTask[waitKey](0.1)
										local v7715, v7716 = envPcall(v_u_5467(envOs.clock, 1))
										if v7715 ~= false or v7716 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [1]")
										end
										local v7758, v7759 = envPcall(v_u_5467(envOs.clock, 2))
										if v7758 ~= true or (not v7759 or (typeof(v7759) ~= type(v7759) or typeof(v7759) ~= "number")) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [2]")
										end
										local v7781, v7782 = envPcall(v_u_5467(envOs.clock, 3))
										if v7781 ~= true or (not v7782 or (typeof(v7782) ~= type(v7782) or typeof(v7782) ~= "number")) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [3]")
										end
										envTask[waitKey](0.1)
										local v7804, v7805 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, 1))
										if v7804 ~= false or v7805 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [4]")
										end
										local v7848, v7849 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, 2))
										if v7848 ~= true or v7849 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [5]")
										end
										local v7871, v7872 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, 3))
										if v7871 ~= true or v7872 ~= nil then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [6]")
										end
										envTask[waitKey](0.1)
										local v7894, v7895 = envPcall(v_u_5467(envOs.clock, (-1)))
										if v7894 ~= false or v7895 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [7]")
										end
										local v7937, v7938 = envPcall(v_u_5467(envOs.clock, (-2)))
										if v7937 ~= false or v7938 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [8]")
										end
										local v7980, v7981 = envPcall(v_u_5467(envOs.clock, (-3)))
										if v7980 ~= false or v7981 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [9]")
										end
										envTask[waitKey](0.1)
										local v8024, v8025 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, (-1)))
										if v8024 ~= false or v8025 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [10]")
										end
										local v8068, v8069 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, (-2)))
										if v8068 ~= false or v8069 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [11]")
										end
										local v8111, v8112 = envPcall(v_u_5467(function()
											envOs[clockKey]()
										end, (-3)))
										if v8111 ~= false or v8112 ~= "C stack overflow" then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("LS_HIDEGLOBAL(os).clock [12]")
										end
										local v_u_8154 = 0
										local function v8178()
											dataModel:GetFullName()
											local function v8155()
												handshakeProbeRemote:FireServer(envTick(), envTostring(handshakeNonce) .. "Handshake_V5")
											end
											local function v8177()
												clearClientStatus(false)
												clearClientStatus(false)
												reportDetection("Handshake dropped")
											end
											xpcall(v8155, v8177)
										end
										local function v8179()
											v_u_8154 = v_u_8154 + 1
											return envCoroutine.wrap(StackLimitCheck)()
										end
										pcall(v8179)
										local v8180 = v_u_8154
										for _ = 1, v_u_8154 - 3 do
											v8178 = envCoroutine.wrap(v8178)
										end
										if not envPcall(v8178) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [7]")
										end
										envTask[waitKey](0.1)
										local v_u_8202
										local function v8203()
											return dataModel.___
										end
										local function v8204()
											v_u_8202 = envDebug.info(2, debugFunctionSelector)
										end
										xpcall(v8203, v8204)
										local function v8205()
											dataModel.GetFullName(dataModel)
											handshakeProbeRemote.FireServer(handshakeProbeRemote)
											v_u_8202(dataModel, "Lighting")
											return dataModel[replicatedStorageName]
										end
										for _ = 1, v8180 - 3 do
											v8205 = envCoroutine.wrap(v8205)
										end
										if not envPcall(v8205) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [13]")
										end
										local garbageCollectorChecksPass = false
										if readGarbageCollectorCount() ~= 0 then
											local v8227 = readGarbageCollectorCount()
											if not rawequal(v8227, 0) and readGarbageCollectorCount() == readGarbageCollectorCount() then
												local v8228 = readGarbageCollectorCount()
												local v8229 = readGarbageCollectorCount
												if rawequal(v8228, v8229()) and readGarbageCollectorCount() == envGcinfo() then
													local v8230 = readGarbageCollectorCount()
													local v8231 = envGcinfo
													if rawequal(v8230, v8231()) and readGarbageCollectorCount() == envCollectgarbage("count") then
														local v8232 = readGarbageCollectorCount()
														local v8233 = envCollectgarbage
														if rawequal(v8232, v8233("count")) and envGcinfo() == envGcinfo() then
															local v8234 = envGcinfo()
															local v8235 = envGcinfo
															if rawequal(v8234, v8235()) then
																local v8236 = readGarbageCollectorCount
																if type(v8236()) == "number" then
																	local v8237 = readGarbageCollectorCount
																	if typeof(v8237()) == "number" then
																		local v8238 = envCollectgarbage
																		if type(v8238("count")) == "number" then
																			local v8239 = envCollectgarbage
																			if typeof(v8239("count")) == "number" then
																				local v8240 = envGcinfo
																				if type(v8240()) == "number" then
																					local v8241 = envGcinfo
																					if typeof(v8241()) == "number" then
																						local v8242 = envCollectgarbage
																						if type(v8242("count")) == "number" then
																							local v8243 = envCollectgarbage
																							if typeof(v8243("count")) == "number" and envCollectgarbage("count") == envGcinfo() then
																								local v8244 = envCollectgarbage("count")
																								local v8245 = envGcinfo
																								if rawequal(v8244, v8245()) and envCollectgarbage("count") == envGcinfo() then
																									local v8246 = envCollectgarbage("count")
																									local v8247 = envGcinfo
																									if rawequal(v8246, v8247()) and envCollectgarbage("count") == envCollectgarbage("count") then
																										local v8248 = envCollectgarbage("count")
																										local v8249 = envCollectgarbage
																										if rawequal(v8248, v8249("count")) and envCollectgarbage("count") == envCollectgarbage("count") then
																											local v8250 = envCollectgarbage("count")
																											local v8251 = envCollectgarbage
																											if rawequal(v8250, v8251("count")) and envCollectgarbage("count") == readGarbageCollectorCount() then
																												local v8252 = envCollectgarbage("count")
																												local v8253 = readGarbageCollectorCount
																												if rawequal(v8252, v8253()) and envCollectgarbage("count") == envGcinfo() then
																													local v8254 = envCollectgarbage("count")
																													local v8255 = envGcinfo
																													if rawequal(v8254, v8255()) and gcinfo == gcinfo then
																														local v8256 = gcinfo
																														local v8257 = gcinfo
																														if rawequal(v8256, v8257) and getfenv(0).gcinfo == gcinfo then
																															local v8258 = getfenv(0).gcinfo
																															local v8259 = gcinfo
																															if rawequal(v8258, v8259) and getfenv(1).gcinfo == gcinfo then
																																local v8260 = getfenv(1).gcinfo
																																local v8261 = gcinfo
																																if rawequal(v8260, v8261) and envCollectgarbage == envCollectgarbage then
																																	local v8262 = envCollectgarbage
																																	local v8263 = envCollectgarbage
																																	if rawequal(v8262, v8263) and getfenv(0).collectgarbage == envCollectgarbage then
																																		local v8264 = getfenv(0).collectgarbage
																																		local v8265 = envCollectgarbage
																																		if rawequal(v8264, v8265) and getfenv(1).collectgarbage == envCollectgarbage then
																																			local v8266 = getfenv(1).collectgarbage
																																			local v8267 = envCollectgarbage
																																			if rawequal(v8266, v8267) and (not envPcall(envCollectgarbage) and (not envPcall(envCollectgarbage, FullTrap) and (not envPcall(envCollectgarbage, "Count") and (not envPcall(envCollectgarbage, "COUNT") and (not envPcall(envCollectgarbage, "count ") and (not envPcall(envCollectgarbage, "count\1") and gcinfo ~= envCollectgarbage)))))) then
																																				local v8268 = gcinfo
																																				local v8269 = envCollectgarbage
																																				if not rawequal(v8268, v8269) and (envPcall(gcinfo) and envPcall(envCollectgarbage, "count")) then
																																					garbageCollectorChecksPass = true
																																				end
																																			end
																																		end
																																	end
																																end
																															end
																														end
																													end
																												end
																											end
																										end
																									end
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
										if not garbageCollectorChecksPass then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("Anti_Hook triggered")
										end
										local v8270 = envGcinfo()
										for _ = 0, 256 do
											dataModel:FindFirstChild(":)")
										end
										local v8271 = envGcinfo() - v8270
										if v8271 ~= 0 or not rawequal(v8271, 0) then
											if v8271 == 1 then
												if v_u_5493 ~= 0 then
													clearClientStatus(false)
													clearClientStatus(false)
													reportDetection("__namecall [4.1]", v8271)
												end
												v_u_5493 = v_u_5493 + 1
											else
												clearClientStatus(false)
												clearClientStatus(false)
												reportDetection("__namecall [4]", v8271)
											end
										end
										local v8313 = envGcinfo()
										for _ = 0, 500 do
											dataModel.FindFirstChild(dataModel, ":)")
										end
										local v8314 = envGcinfo() - v8313
										if v8314 ~= 0 or not rawequal(v8314, 0) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [7] ", difference)
										end
										local v_u_8336
										local function v8337()
											dataModel:___()
										end
										local function v8338()
											v_u_8336 = envDebug.info(2, debugFunctionSelector)
										end
										xpcall(v8337, v8338)
										local v8339 = v_u_8336
										for _ = 1, 197 do
											v_u_8336 = envCoroutine.wrap(v8339)
											v8339 = v_u_8336
										end
										local v8340, v8341 = envPcall(v8339, dataModel)
										if v8340 or (v8341 ~= "Trying to call method on object of type: `DataModel` with incorrect arguments." or v8341:find("C stack overflow")) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__namecall [8]")
										end
										envTask[waitKey]()
										envTask[spawnKey](function()
											local v_u_8405
											local function v8406()
												dataModel:___()
											end
											local function v8407()
												v_u_8405 = envDebug.info(2, debugFunctionSelector)
											end
											xpcall(v8406, v8407)
											dataModel:GetFullName()
											local v8408 = v_u_8405
											for _ = 1, 197 do
												v_u_8405 = envCoroutine.wrap(v8408)
												v8408 = v_u_8405
											end
											dataModel:GetFullName()
											local v8409, v8410 = envPcall(v8408, workspace)
											if v8409 or (v8410 ~= "Trying to call method on object of type: `Workspace` with incorrect arguments." or v8410:find("C stack overflow")) then
												clearClientStatus(false)
												clearClientStatus(false)
												reportDetection("__namecall [9]")
											end
										end)
										envTask[waitKey](0.1)
										local v_u_8452
										local function v8453()
											return dataModel._____
										end
										local function v8454()
											v_u_8452 = envDebug.info(2, debugFunctionSelector)
										end
										xpcall(v8453, v8454)
										local v8455 = v_u_8452
										for _ = 1, 197 do
											v_u_8452 = envCoroutine.wrap(v_u_5446)
											v8455 = v_u_8452
										end
										local v8456, v8457 = envPcall(v8455, dataModel, "Workspace")
										if not v8456 or v8457 ~= workspace then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [14]")
										end
										(function()
											v_u_1834()
										end)()
										local v8478 = envGcinfo()
										for _ = 0, 100 do
											v_u_5446(dataModel, "FindService", dataModel, "Chat")
										end
										local v8479 = envGcinfo() - v8478
										if v8479 ~= 0 and v8479 ~= 1 or not (rawequal(v8479, 0) or rawequal(v8479, 1)) then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index tampering detected. [4]", v8479)
										end
										local v8501 = envOs[clockKey]()
										for _ = 0, 100 do
											local function v8502()
												return dataModel.SoundService
											end
											pcall(v8502)
										end
										local v8503 = envOs[clockKey]() - v8501
										if v8503 > 1 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index tampering detected. experimental [5]", v8503)
										end
										local v8525 = envOs[clockKey]()
										for _ = 0, 100 do
											dataModel.FindFirstChild(dataModel, "Chat")
										end
										local v8526 = envOs[clockKey]() - v8525
										if v8526 > 1.3 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index tampering detected. [6]", v8526)
										end
										local v8548 = envOs[clockKey]()
										for _ = 0, 100 do
											v_u_5446(dataModel, "FindService", dataModel, "Chat")
										end
										local v8549 = envOs[clockKey]() - v8548
										if v8549 > 0.1 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index tampering detected. [8]", v8549)
										end
										for v8571, v8572 in math or pairs(math) or (ipairs(math) or next(math)) do
											if type(v8572) == "function" or typeof(v8572) == "function" then
												local v8573, v8574 = envPcall(v8572)
												if not v8573 and v8574 ~= ("missing argument #1 to \'%s\' (number expected)"):format(v8571) then
													if v8571 == "ldexp" then
														if v8574 ~= ("missing argument #2 to \'%s\' (number expected)"):format(v8571) then
															clearClientStatus(false)
															clearClientStatus(false)
															reportDetection("Math library manipulation detected. [1] ", v8571)
														end
													else
														clearClientStatus(false)
														clearClientStatus(false)
														reportDetection("Math library manipulation detected. [2] ", v8571)
													end
												end
											end
											if type(v8572) == typeof(v8572) then
												continue
											end
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("Math library manipulation detected. [3] ", v8571)
										end
										local mathConstantsMatch = false
										if envMath.huge == (1 / 0) and (envMath.huge == (1 / 0) and envTostring(envMath.huge) == "inf") then
											local v8637 = envMath.huge
											if type(v8637) == "number" then
												local v8638 = envMath.huge
												if typeof(v8638) == "number" and (envMath.pi == 3.141592653589793 and envTostring(envMath.pi) == "3.141592653589793") then
													local v8639 = envMath.pi
													if type(v8639) == "number" then
														local v8640 = envMath.pi
														if typeof(v8640) == "number" then
															mathConstantsMatch = true
														end
													end
												end
											end
										end
										if not mathConstantsMatch then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("Math library manipulation detected. [4] (huge/pi)")
										end
										v_u_5441 = difference
										local v8641 = envOs[clockKey]()
										for _ = 0, 200 do
											dataModel.WaitForChild(dataModel, "Chat")
										end
										local v8642 = envOs[clockKey]() - v8641
										if v8642 > 1 or v8642 < 0 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [1.1]", v8642)
										end
										local v8663 = v8642 - v_u_5442
										if v8663 > 1 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [1.2]", v8663)
										end
										v_u_5442 = v8642
										local v8684 = envOs[clockKey]()
										for _ = 0, 200 do
											local v8685 = dataModel.TextChatService
											typeof(v8685)
										end
										local v8686 = envOs[clockKey]() - v8684
										if (v8686 > 0.09 or v8686 < 0) and v_u_5445 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__index [2]", v8686)
										end
										local v8708 = envOs[clockKey]()
										for _ = 0, 200 do
											envWorkspace.Archivable = not envWorkspace.Archivable
										end
										local v8709 = envOs[clockKey]() - v8708
										if v8709 > 0.5 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__newindex [1.1]", v8709)
										end
										local v8730 = v8709 - v_u_5443
										if v8730 > 0.001 and (v8730 < 0.000315 and (dataModel.isLoaded(dataModel) or dataModel:isLoaded(dataModel))) or v8709 < 0 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__newindex [1.2]", v8730)
										end
										v_u_5443 = v8709
										local v8752 = envOs[clockKey]()
										for _ = 0, 200 do
											envWorkspace.Name = "Workspace"
										end
										local v8753 = envOs[clockKey]() - v8752
										if v8753 >= 1 or v8753 < 0 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__newindex [2.1]", v8753)
										end
										local v8775 = v8753 - v_u_5444
										if v8775 > 0.001935 and v8775 < 0.00035 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__newindex [2.2]", v8775)
										end
										v_u_5444 = v8753;
										(function()
											v_u_1835()
										end)()
										envTask[waitKey](7)
										return
									end)
									v_u_1649 = v_u_1826(function(p8837)
										return "Hooks detected: " .. p8837
									end)
									v5329(function()
										if v_u_1649("__index") == nil then
											clearClientStatus(false)
											invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("xs-"))
										end
										local _ = dataModel.Players.LocalPlayer.Character
										local v8858 = {
											{ envMath[randomKey]() }
										}
										local v_u_8859
										local v8860 = envSetmetatable(v8858, {
											["__mode"] = "v",
											["__newindex"] = nil,
											["__metatable"] = nil,
											["__newindex"] = function(...)
												v_u_8859 = true
											end,
											["__metatable"] = envTostring(dataModel.Players.LocalPlayer.UserId)
										})
										v8858.Grr = "Hello!"
										if not v_u_8859 == true then
											clearClientStatus(false)
											reportDetection("Spoofed metatable")
										end
										local v8882 = envGetmetatable(v8858)
										if envTostring(dataModel.Players.LocalPlayer.UserId) == not v8882 then
											clearClientStatus(false)
											reportDetection("Spoofed metatable x2")
										end
										if v8860 ~= v8858 then
											clearClientStatus(false)
											reportDetection("Spoofed metatable x3")
										end
										if v8860.X ~= nil then
											clearClientStatus(false)
											reportDetection("Spoofed metatable x4")
										end
										if v_u_5373 == not getfenv()[v_u_1642] then
											clearClientStatus(false)
											reportDetection("Fenv spoofing")
										end
										PartClient = envInstance[constructorKey]("Part")
										if not getfenv(0).PartClient then
											clearClientStatus(false)
											reportDetection("Fenv spoofing x3")
										end
										local v8987, v8988 = v_u_5375(1)
										if v8987 ~= 1 or v8988 ~= 0 then
											invokeServer(clientRemote, remoteAuthToken, encodeClientMessage("Env tampering [2]"))
											local v9010 = 146123
											local v9011 = 1110797
											if v9010 <= 0 then
												return
											end
											if v9010 <= 1256920 - v9011 and v9010 <= 1256934 - v9011 then
												if v_u_3312 ~= true then
													for v9012 = 0, envMath.huge do
														({})[v9012 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
													end
													stallClient()
												end
												v9010 = 71947
											end
										end
										local v9013 = envGcinfo()
										for _ = 0, 200 do
											envGcinfo()
										end
										local v9014 = envGcinfo() - v9013
										if v9014 ~= 0 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__call [2]", v9014)
										end
										local v9036 = envGcinfo()
										for _ = 0, 200 do
											envCollectgarbage("count")
										end
										local v9037 = envGcinfo() - v9036
										if v9037 ~= 0 then
											clearClientStatus(false)
											clearClientStatus(false)
											reportDetection("__call [3]", v9037)
										end
										local v9059 = envGcinfo()
										for _ = 0, 200 do
											envWorkspace.Name = "Workspace"
										end
										local v9060 = envGcinfo() - v9059
										if v9060 ~= 0 then
											clearClientStatus(false)
											reportDetection("__newindex [4]", v9060)
										end
										local v_u_9061
										local v_u_9062
										local v_u_9063
										local v_u_9064
										local v_u_9065
										local v_u_9066
										local function v9067()
											return dataModel.____
										end
										local function v9069(p9068)
											v_u_9061 = envDebug.info(2, debugFunctionSelector)
											v_u_9064 = p9068
										end
										xpcall(v9067, v9069)
										local function v9070()
											dataModel:____()
										end
										local function v9072(p9071)
											v_u_9062 = envDebug.info(2, debugFunctionSelector)
											v_u_9065 = p9071
										end
										xpcall(v9070, v9072)
										local function v9073()
											dataModel.____ = 0
										end
										local function v9075(p9074)
											v_u_9063 = envDebug.info(2, debugFunctionSelector)
											v_u_9066 = p9074
										end
										xpcall(v9073, v9075)
										local v9076, v9077 = envPcall(v_u_9061)
										local v9078, v9079 = envPcall(v_u_9062)
										local gameMetatableChecksPass = false
										if v_u_5447 and (v_u_9062 and v_u_5447 == v_u_9062) then
											local v9080 = v_u_5447
											local v9081 = v_u_9062
											if rawequal(v9080, v9081) and (v_u_5446 and (v_u_9061 and v_u_5446 == v_u_9061)) then
												local v9082 = v_u_5446
												local v9083 = v_u_9061
												if rawequal(v9082, v9083) and (v_u_5448 and (v_u_9063 and v_u_5448 == v_u_9063)) then
													local v9084 = v_u_5448
													local v9085 = v_u_9063
													if rawequal(v9084, v9085) and (v_u_5449 and (v_u_9064 and v_u_5449 == v_u_9064)) then
														local v9086 = v_u_5449
														local v9087 = v_u_9064
														if rawequal(v9086, v9087) and (v_u_5450 and (v_u_9065 and v_u_5450 == v_u_9065)) then
															local v9088 = v_u_5450
															local v9089 = v_u_9065
															if rawequal(v9088, v9089) and (v_u_5451 and (v_u_9066 and v_u_5451 == v_u_9066)) then
																local v9090 = v_u_5451
																local v9091 = v_u_9066
																if rawequal(v9090, v9091) and (not v9076 and (v9077 and (not v9078 and (v9079 and (not v_u_5461 and (v_u_5462 and (not v_u_5463 and (v_u_5464 and v9076 == v_u_5461)))))))) then
																	local v9092 = v_u_5461
																	if rawequal(v9076, v9092) and v9078 == v_u_5463 then
																		local v9093 = v_u_5463
																		if rawequal(v9078, v9093) and v9077 == v_u_5462 then
																			local v9094 = v_u_5462
																			if rawequal(v9077, v9094) and v9079 == v_u_5464 then
																				local v9095 = v_u_5464
																				if rawequal(v9079, v9095) and v_u_5462 == "missing argument #1 (Instance expected)" then
																					local v9096 = v_u_5462
																					if rawequal(v9096, "missing argument #1 (Instance expected)") and v_u_5464 == "missing argument #1 (Instance expected)" then
																						local v9097 = v_u_5464
																						if rawequal(v9097, "missing argument #1 (Instance expected)") and (v9077 == "missing argument #1 (Instance expected)" and (rawequal(v9077, "missing argument #1 (Instance expected)") and (v9079 == "missing argument #1 (Instance expected)" and rawequal(v9079, "missing argument #1 (Instance expected)")))) then
																							gameMetatableChecksPass = true
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
										if not gameMetatableChecksPass then
											clearClientStatus(false)
											reportDetection("Game MT hooks")
										end
										local v9098 = envGcinfo()
										for _ = 1, 100 do
											dataModel[getServiceKey](dataModel, "VRService")
											local _ = dataModel.VRService
										end
										local v9099 = envGcinfo() - v9098
										if v9099 ~= 0 then
											if v9099 == 1 then
												if warnsHMM ~= 0 then
													clearClientStatus(false)
													reportDetection("hookmetamethod [1]:", envTostring(v9099) .. " : " .. envTostring(warnsHMM))
												end
												warnsHMM = warnsHMM + 1
											elseif v9099 > 5 then
												clearClientStatus(false)
												reportDetection("hookmetamethod [2]:", v9099)
											end
										end
										a = nil
										local function v9142()
											return dataModel.AAAAAAA
										end
										local function v9143()
											v_u_5491 = envDebug.info(2, debugFunctionSelector)
										end
										xpcall(v9142, v9143)
										local v9144 = envGcinfo()
										local v9145 = v_u_5480(v_u_5491)
										local _ = envGcinfo() - v9144
										if v9145 then
											clearClientStatus(false)
											reportDetection("Stack size changed. [1.1] (" .. v9145 .. ")")
											return
										else
											if v_u_5472 ~= 16378 then
												clearClientStatus(false)
												reportDetection("Stack size changed. [2.1] (" .. v_u_5472 .. ")")
											end
											if v_u_5473 ~= 16378 then
												if v_u_5473 == 16379 then
													if v_u_5471 ~= 0 then
														clearClientStatus(false)
														reportDetection("Stack size changed. [3.1] (" .. v_u_5473 .. ")")
													end
													v_u_5471 = v_u_5471 + 1
												else
													clearClientStatus(false)
													reportDetection("Stack size changed. [3.1] (" .. v_u_5473 .. ")")
												end
											end
											v_u_5473 = 0
											local function v9228()
												dataModel.AAAAAAA = 0
											end
											local function v9229()
												v_u_5492 = envDebug.info(2, debugFunctionSelector)
											end
											xpcall(v9228, v9229)
											local v9230 = envGcinfo()
											local v9231 = v_u_5490(v_u_5492)
											local _ = envGcinfo() - v9230
											if v9231 then
												clearClientStatus(false)
												reportDetection("Stack size changed. [1.2] (" .. v9231 .. ")")
											else
												if v_u_5482 ~= 16378 then
													clearClientStatus(false)
													reportDetection("Stack size changed. [2.2] (" .. v_u_5482 .. ")")
												end
												if v_u_5483 ~= 16378 then
													if v_u_5483 == 16379 then
														if v_u_5481 ~= 0 then
															clearClientStatus(false)
															reportDetection("Stack size changed. [3.2] (" .. v_u_5483 .. ")")
														end
														v_u_5481 = v_u_5481 + 1
													else
														clearClientStatus(false)
														reportDetection("Stack size changed. [3.2] (" .. v_u_5483 .. ")")
													end
												end
												v_u_5483 = 0
												local v9312, v9313 = envPcall(function()
													workspace[{}] = true
												end)
												if v9312 or not v9313:find("invalid argument #2 %(string expected, got table%)") then
													clearClientStatus(false)
													reportDetection("Improper hook detected.", 14)
												end
												local v9335, v9336 = envPcall(function()
													return dataModel[{}]
												end)
												if v9335 or not v9336:find("invalid argument #2 %(string expected, got table%)") then
													clearClientStatus(false)
													reportDetection("Improper hook detected.", 13)
												end
												local v_u_9358 = false
												local function v9359()
													return dataModel[{}]
												end
												local function v9449(_)
													for v_u_9360 = 0, 20 do
														local v9361, v9362 = envPcall(function()
															if getfenv(v_u_9360) == v_u_1645 and getfenv(envTostring(v_u_9360)) == v_u_1645 then
																local _ = select(2, envPcall(getfenv, v_u_9360)) == v_u_1645
															end
														end)
														if (not v9361 or v9362) and v_u_9360 < 8 then
															clearClientStatus(false)
															reportDetection("Improper hook detected.", 11)
														end
														if (not v9361 or v_u_9360 <= 8) and (not v9362 or v9362:find("invalid argument #1 to \'getfenv\' %(invalid level%)")) then
															continue
														end
														clearClientStatus(false)
														reportDetection("Improper hook detected.", 10)
													end
													local v9426, v9427 = envPcall(function()
														if getfenv() ~= v_u_1645 or select(2, envPcall(getfenv)) ~= v_u_1645 then
															clearClientStatus(false)
															reportDetection("Improper hook detected.", 9)
														end
													end)
													if not v9426 or v9427 then
														clearClientStatus(false)
														reportDetection("Improper hook detected.", 8)
													end
													v_u_9358 = true
												end
												local _, _ = xpcall(v9359, v9449)
												local v_u_9450 = false
												local function v9561(_)
													for v_u_9451 = 0, 20 do
														local v9473, v9474 = envPcall(function()
															if getfenv(v_u_9451) ~= v_u_1645 or (getfenv(envTostring(v_u_9451)) ~= v_u_1645 or select(2, envPcall(getfenv, v_u_9451)) ~= v_u_1645) then
																clearClientStatus(false)
																reportDetection("Improper hook detected.", 6)
															end
														end)
														if (not v9473 or v9474) and v_u_9451 < 8 then
															clearClientStatus(false)
															reportDetection("Improper hook detected.", 5)
														end
														if (not v9473 or v_u_9451 <= 8) and (not v9474 or v9474:find("invalid argument #1 to \'getfenv\' %(invalid level%)")) then
															continue
														end
														clearClientStatus(false)
														reportDetection("Improper hook detected.", 4)
													end
													local v9538, v9539 = envPcall(function()
														if getfenv() ~= v_u_1645 or select(2, envPcall(getfenv)) ~= v_u_1645 then
															clearClientStatus(false)
															reportDetection("Improper hook detected.", 3)
														end
													end)
													if not v9538 or v9539 then
														clearClientStatus(false)
														reportDetection("Improper hook detected.", 2)
													end
													v_u_9450 = true
												end
												local _, _ = xpcall(function()
													workspace[{}] = true
												end, v9561);
												(function()
													v_u_1840()
												end)()
												envTask[waitKey](4)
											end
										end
									end)
									envGcinfo()
									local _ = dataModel.getService(dataModel, "Players").localPlayer
									local _ = dataModel.ContentProvider
									Instance.new("Folder")
									local v_u_9624 = dataModel:GetService("UserInputService")
									dataModel.Players.LocalPlayer:GetMouse()
									local v_u_9625 = workspace.CurrentCamera
									local v_u_9626 = 0
									local v_u_9627 = tick()
									local v_u_9649 = dataModel:GetService("UserInputService")
									local v_u_9650
									local v_u_9651
									local v_u_9652 = 0
									function HPvrMQwjTLcKHtNcyuHeFAN(prefixedText)
										local base64Text = prefixedText:gsub(string.sub(prefixedText, 0, 55), "")
										return string.gsub(base64Text, "[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", ""):gsub(".", function(base64Character)
											if base64Character == "=" then
												return ""
											end
											local alphabetIndex = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):find(base64Character) - 1
											local encodedBits = ""
											for bitIndex = 6, 1, (-1) do
												encodedBits = encodedBits .. (alphabetIndex % 2 ^ bitIndex - alphabetIndex % 2 ^ (bitIndex - 1) > 0 and "1" or "0")
											end
											return encodedBits
										end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(bitGroup)
											if #bitGroup ~= 8 then
												return ""
											end
											local byteValue = 0
											for byteBitIndex = 1, 8 do
												byteValue = byteValue + (bitGroup:sub(byteBitIndex, byteBitIndex) == "1" and (2 ^ (8 - byteBitIndex) or 0) or 0)
											end
											return string.char(byteValue)
										end)
									end
									local function decodedTextResult(text, replacementCount)
										return text, replacementCount
									end
									local v_u_9662 = {
										Enum.KeyCode.J,
										Enum.KeyCode.C,
										Enum.KeyCode.X,
										Enum.KeyCode.Q,
										Enum.KeyCode.B
									}
									function crmt()
										local v9663 = v_u_9649:GetMouseLocation()
										local v9664 = v_u_9625:ViewportPointToRay(v9663.X, v9663.Y)
										local v9665 = RaycastParams.new()
										v9665.FilterType = Enum.RaycastFilterType.Include
										v9665.FilterDescendantsInstances = { workspace.Map }
										local v9666 = workspace:Raycast(v9664.Origin, v9664.Direction * 1000, v9665)
										if v9666 then
											v9666 = v9666.Instance
										end
										return v9666
									end
									local v9667 = dataModel:GetService(decodedTextResult("LogService", 11))
									local v_u_9668 = {
										decodedTextResult("rayfield", 9),
										decodedTextResult("god mode", 9),
										decodedTextResult("south bronx", 12),
										decodedTextResult("does not contain", 17),
										decodedTextResult("Intellectual", 12),
										decodedTextResult("atm gui not found", 18),
										decodedTextResult("check1", 6)
									}
									v9667.MessageOut:Connect(function(p9669, p9670)
										if p9670 == Enum.MessageType.MessageInfo or p9670 == Enum.MessageType.MessageOutput then
											for _, v9671 in v_u_9668 do
												if not string.find(string.lower(p9669), v9671) then
													continue
												end
												reportDetection(decodedTextResult("Third Party Logging", 20), p9669, true)
												return
											end
										end
									end)
									v_u_9649.InputChanged:Connect(function(p9672)
										if p9672.UserInputType == Enum.UserInputType.MouseMovement then
											local v9673 = crmt()
											if v9673 then
												if v9673:IsA("BasePart") then
													if v9673 ~= v_u_9650 then
														if v_u_9651 then
															v_u_9651:Disconnect()
															v_u_9651 = nil
														end
														v_u_9650 = v9673
														v_u_9651 = v_u_9650.Destroying:Connect(function()
															for _, v9695 in v_u_9662 do
																if not v_u_9649:IsKeyDown(v9695) then
																	continue
																end
																v_u_9652 = v_u_9652 + 1
															end
															if v_u_9652 >= 3 then
																reportDetection("C Strike", nil, true)
																v_u_9651:Disconnect()
															end
															v_u_9650 = nil
															v_u_9651:Disconnect()
														end)
													end
												end
											else
												return
											end
										else
											return
										end
									end)
									function characterAdded(p9696)
										if Connection then
											Connection:Disconnect()
										end
										v_u_9626 = 0
										KfLjzAqWxYhBdTpUvEoGmVrQdS = p9696:WaitForChild(decodedTextResult("Humanoid", 9))
										v_u_4052 = p9696:WaitForChild("HumanoidRootPart")
										v_u_1648 = KfLjzAqWxYhBdTpUvEoGmVrQdS.MoveToFinished:Once(function()
											reportDetection(decodedTextResult("Humanoid Tampering", 18), decodedTextResult("MoveTo", 6), true)
											v_u_1648:Disconnect()
											v_u_1648 = nil
										end)
										Connection = v_u_4052:GetPropertyChangedSignal("CFrame"):Connect(function()
											if tick() - v_u_9627 > 5 then
												v_u_9626 = 0
												v_u_9627 = tick()
											end
											if v_u_9624.MouseBehavior ~= Enum.MouseBehavior.LockCenter and not KfLjzAqWxYhBdTpUvEoGmVrQdS.SeatPart then
												v_u_9626 = v_u_9626 + 1
												if v_u_9626 >= 250 then
													if Connection then
														Connection:Disconnect()
													end
													if v_u_1647 then
														v_u_1647:Disconnect()
													end
													reportDetection("Tween Teleport", "HRP CFrame Modified 2", true)
												end
											end
										end)
									end
									characterAdded(dataModel.Players.LocalPlayer.Character)
									v_u_1647 = dataModel.Players.LocalPlayer.CharacterAdded:Connect(characterAdded)
									local v_u_9758 = gcinfo()
									v5329(function()
										if dataModel:FindService("VirtualUser") then
											clearClientStatus()
											reportDetection("VTT User detected", nil)
										end
										local v9759 = gcinfo() - v_u_9758
										if v9759 > 29000 then
											task.delay(4, function()
												if v_u_3312 == true then
													return
												else
													for v9760 = 0, math.huge do
														({})[v9760 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
													end
													stallClient()
													while true do

													end
												end
											end)
											clearClientStatus(false)
											reportDetection("Type 2", v9759)
											wait(0.8)
											if v_u_3312 ~= true then
												for v9761 = 0, math.huge do
													({})[v9761 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
												end
												stallClient()
												while true do

												end
											end
										else
											v_u_9758 = gcinfo()
										end
										if v_u_3177 ~= nil then
											clearClientStatus(false)
											reportDetection("Type 4", v_u_3177)
										end
										if dataModel["Run Service"].IsStudio(dataModel["Run Service"]) then
											local function v9782()
												dataModel:IsDescendantOf(v_u_3179)
											end
											pcall(v9782)
										end
										if dataModel:FindService("OpenCloudService") then
											clearClientStatus(false)
											reportDetection("  ", 0)
										end
										(function()
											v_u_1841()
										end)()
										task.wait()
									end)
									local v_u_9783 = 0
									local v_u_9784 = 0
									local v_u_9785 = 0
									local v_u_9786
									local v_u_9787 = 0
									local v_u_9788 = 0
									local function v_u_9789()
										v_u_9787 = v_u_9787 + 1
										if v_u_9787 < 19996 then
											return v_u_9789()
										else
											return envDebug.traceback()
										end
									end
									local function v_u_9790()
										v_u_9783 = v_u_9783 + 1
										if v_u_9783 < 16379 then
											return v_u_9790()
										else
											return envDebug.traceback()
										end
									end
									local function v_u_9791()
										v_u_9784 = v_u_9784 + 1
										if v_u_9784 < 19996 then
											return v_u_9791()
										else
											return envDebug.traceback()
										end
									end
									local function v_u_9792()
										v_u_9785 = v_u_9785 + 1
										if v_u_9785 < 19996 then
											return v_u_9792()
										else
											return envDebug.traceback()
										end
									end
									v5329(function()
										local v9793 = v_u_9790
										local function v9836(p9794)
											if v_u_9783 == 16379 or v_u_9783 == 16380 then
												if envString.find(p9794, "stack overflow") then
													clearClientStatus(false)
													reportDetection("Stack size changed. [4] (" .. v_u_9783 .. ")")
												end
											else
												traceMarker(v_u_9783)
												envTask[waitKey]()
											end
										end
										xpcall(v9793, v9836)
										local v9837 = v_u_9791
										local function v9879(p9838)
											if v_u_9784 > 16380 and v_u_9784 < 16383 then
												envTask[waitKey]()
											elseif envString.find(p9838, "stack overflow") and v_u_9784 ~= 19996 then
												clearClientStatus(false)
												reportDetection("Stack size changed. [5] (" .. v_u_9784 .. ")")
											end
										end
										xpcall(v9837, v9879)
										local v9880 = v_u_9792
										local function v9922(p9881)
											if v_u_9785 > 16380 and v_u_9785 < 16383 then
												envTask[waitKey]()
											elseif envString.find(p9881, "stack overflow") and v_u_9785 ~= 19996 then
												clearClientStatus(false)
												reportDetection("Stack size changed. [6] (" .. v_u_9785 .. ")")
											end
										end
										xpcall(v9880, v9922)
										if v_u_9783 ~= 16379 then
											clearClientStatus(false)
											reportDetection("Stack size changed. [7] (" .. v_u_9783 .. ")")
										end
										if v_u_9784 ~= 19996 then
											clearClientStatus(false)
											reportDetection("Stack size changed. [8] (" .. v_u_9784 .. ")")
										end
										if v_u_9785 ~= 19996 then
											clearClientStatus(false)
											reportDetection("Stack size changed. [9] (" .. v_u_9785 .. ")")
										end
										v_u_9783 = 0
										v_u_9784 = 0
										if v_u_9785 > 3000 then
											v_u_9785 = 0
										end
										local v_u_9986 = 0
										local function v9987()
											v_u_9986 = v_u_9986 + 1
											envDebug.info(1, debugFunctionSelector)()
										end
										pcall(v9987)
										if v_u_9986 ~= 19996 then
											clearClientStatus(false)
											reportDetection("Stack size changed. [10] (" .. v_u_9986 .. ")")
										end
										envTick()
										v_u_9787 = 0
										local v10009 = v_u_9789
										local function v10052(p10010)
											if v_u_9787 <= 16380 or v_u_9787 >= 16383 then
												if not envString.find(p10010, "stack overflow") then
													clearClientStatus(false)
													reportDetection("Stack size changed. [12] (" .. p10010 .. ")")
												end
											end
										end
										local v10053, v10054 = xpcall(v10009, v10052)
										if v10053 then
											local v10055 = #envString.split(v10054, "\n")
											local v10056 = v_u_9786
											if type(v10056) == "number" then
												if v10055 ~= v_u_9786 then
													clearClientStatus(false)
													reportDetection("Stack size changed. [13] (" .. v_u_9786 .. " | " .. v10055 .. ")")
												end
											else
												v_u_9786 = v10055
											end
										end
										if v_u_9788 > 5 then
											traceMarker("Stack [15] ", v_u_9788)
											clearClientStatus(false)
											reportDetection("Stack size changed. [15] (" .. v_u_9788 .. ")")
											v_u_9788 = 0
										end
										(function()
											v_u_1836()
										end)()
										envTask[waitKey](10)
									end)
									deltaTime = envOs[clockKey]() - v_u_1640
									return
								else
									for v10099 = 0, envMath.huge do
										({})[v10099 + 1] = {{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
									end
									stallClient()
									while true do

									end
								end
							end
						end)(nil, function()
							envScript.Archivable = false
						end, envDebug.info(2, debugFunctionSelector), envOs.time(), v_u_3176)
					end)()
					local v_u_10120
					local v10121 = {
						{
							function(...)
								return v_u_10120[0]
							end,
							1 - 0 * envTonumber(envString.rep("999", 1000) - 90),
							1,
							(-10),
							{
								[2] = 0
							},
							100
						}
					}
					local v10143 = { function()
							envScript.SetAttribute(v_u_3176, v_u_326, v_u_1630:NextInteger(100, 10000))
							return function()
								return {
									v_u_1633.SetAttribute,
									v_u_1633.GetAttributes,
									v_u_326,
									v_u_1633
								}
							end
						end }
					local v10144 = {
						1 - 0 * envTonumber(envString.rep("999", 1000) - 90),
						4,
						(-10),
						{
							[2] = 0
						},
						100
					}
					local v10145 = {}
					local v10146 = { v_u_10120 }
					__set_list(v10145, 1, {envString.rep(envTostring(4), 4), v_u_1630:NextInteger(100, 10000), false, v10146})
					v10145[0] = typeof(1, "1", (-10))
					__set_list(v10121, 1, {v10143, v10144, v10145, {
	"k",
	{
		1,
		{ "(tonumber(\'1\') /\n\t1 * 2\n\t- ((1 - 0 and {\n\t\t(0) {\'1\'}\n\t})))" }
	},
	"x",
	{
		[envString.rep("X", 200)] = envTonumber(envString.rep("90", 100)) - 0.1 * v_u_1630:NextInteger(100, 10000)
	}
}})
					v_u_10120 = v10121
					local v_u_10147 = dataModel[getServiceKey](dataModel, "Players").LocalPlayer
					local v_u_10148 = {}
					local _ = envScript.FindFirstChild
					local _ = envScript.FindFirstChildOfClass;
					(function()
						local v10149 = v_u_10147.Character
						if v10149 then
							v_u_10120[1][1]()()[1](v_u_10120[1][1]()()[4], v_u_10120[1][1]()()[2](v_u_10120[1][1]()()[4])[v_u_10120[1][1]()()[3]], nil)
							if v10149 == v_u_10148[1] and (v_u_10148[2] and v_u_10148[2].Parent) then
								return v_u_10148[2]
							end
							local v10150 = envNewproxy(true)
							v_u_10148 = { v10149, v10150 }
							return v10150
						end
					end)()
					getfenv(0).script = v_u_10148[2]
					n = { "Ayo dont spy on my env!!" }
					eee = 100
					eee = eee * 1
					J0yOlDuSh1pf4tRw54as = "c8ugGNwF7yp2xz27Tmzv"
					local v_u_10151 = getfenv or function()
						return _ENV
					end
					local v10173 = envSetmetatable({}, {
						["__metatable"] = "The metatable is locked",
						["__index"] = nil,
						["__namecall"] = nil,
						["__call"] = nil,
						["__newindex"] = nil,
						["__tostring"] = nil,
						["__eq"] = nil,
						["__len"] = nil,
						["__index"] = function(p10152, ...)
							local v10153 = { ... }
							local v10154 = getfenv(2) or select(2, envPcall(getfenv))
							local v10155 = v10153[1] or rawget(v10153, 1)
							if v10155 == "messagebox" or (v10155 == "setclipboard" or (v10155 == "J0yOlDuSh1pf4tRw54as" or rawequal(v10155, "messagebox") and (rawequal(v10155, "setclipboard") and rawequal(v10155, "J0yOlDuSh1pf4tRw54as")))) then
								local v10156 = v_u_10151
								if rawequal(v10154, v10156(2)) and (not v10154.messagebox and (not v10154.setclipboard and (not rawget(v10154, "messagebox") and (not rawget(v10154, "setclipboard") and (v10154.J0yOlDuSh1pf4tRw54as == "c8ugGNwF7yp2xz27Tmzv" and (v10154.J0yOlDuSh1pf4tRw54as == v_u_10151(2).J0yOlDuSh1pf4tRw54as and (p10152 and (... and (v10153 and #v10153 > 0))))))))) then
									if not (envTable.find(v10153, "setfenv") or envTable.find(v10153, "script")) then
										return v_u_10151()[...] or rawget(p10152, ...)
									end
									local v10157 = v10154.script
									v_u_10151().script = v10157
									getfenv().script = v10157
									v_u_3176 = v10157
									v_u_3178[envTonumber(v_u_888)] = 2919200
								else
									local v10158 = v10154.script
									v_u_10151().script = v10158
									getfenv().script = v10158
									v_u_3176 = v10158
									v_u_3178[envTonumber(v_u_888)] = 2919200
								end
							else
								local v10159 = v10154.script
								v_u_10151().script = v10159
								getfenv().script = v10159
								v_u_3176 = v10159
								v_u_3178[envTonumber(v_u_888)] = 2919200
								return
							end
						end,
						["__namecall"] = function(_, ...)
							local v10160 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10160
							getfenv().script = v10160
							v_u_3176 = v10160
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__call"] = function(_, ...)
							local v10161 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10161
							getfenv().script = v10161
							v_u_3176 = v10161
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__newindex"] = function(p10162, p10163, p10164)
							local v10165 = getfenv(2) or select(2, envPcall(getfenv))
							local v10166 = v_u_10151
							if rawequal(v10165, v10166(2)) and (not v10165.messagebox and (not v10165.setclipboard and (not rawget(v10165, "messagebox") and (not rawget(v10165, "setclipboard") and (v10165.J0yOlDuSh1pf4tRw54as == "c8ugGNwF7yp2xz27Tmzv" and (v10165.J0yOlDuSh1pf4tRw54as == v_u_10151(2).J0yOlDuSh1pf4tRw54as and (p10162 and p10163))))))) then
								if (p10163 ~= "script" or p10164 == nil) and (p10163 == "script" and p10164 == nil) then
									local v10167 = v_u_10151()
									return rawset(v10167, p10163, p10164)
								end
								local v10168 = v10165.script
								v_u_10151().script = v10168
								getfenv().script = v10168
								v_u_3176 = v10168
								v_u_3178[envTonumber(v_u_888)] = 2919200
							else
								local v10169 = v10165.script
								v_u_10151().script = v10169
								getfenv().script = v10169
								v_u_3176 = v10169
								v_u_3178[envTonumber(v_u_888)] = 2919200
							end
						end,
						["__tostring"] = function(_, ...)
							local v10170 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10170
							getfenv().script = v10170
							v_u_3176 = v10170
							v_u_3178[envTonumber(v_u_888)] = 2919200
							return nil
						end,
						["__eq"] = function(_, ...)
							local v10171 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10171
							getfenv().script = v10171
							v_u_3176 = v10171
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__len"] = function(_, ...)
							local v10172 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10172
							getfenv().script = v10172
							v_u_3176 = v10172
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end
					})
					local v10181 = {
						["__metatable"] = "The metatable is locked",
						["__index"] = nil,
						["__namecall"] = nil,
						["__call"] = nil,
						["__newindex"] = nil,
						["__tostring"] = nil,
						["__eq"] = nil,
						["__len"] = nil,
						["__index"] = function(_, ...)
							local v10174 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10174
							getfenv().script = v10174
							v_u_3176 = v10174
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__namecall"] = function(_, ...)
							local v10175 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10175
							getfenv().script = v10175
							v_u_3176 = v10175
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__call"] = function(_, ...)
							local v10176 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10176
							getfenv().script = v10176
							v_u_3176 = v10176
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__newindex"] = function(_, _, _)
							local v10177 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10177
							getfenv().script = v10177
							v_u_3176 = v10177
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__tostring"] = function(_, ...)
							local v10178 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10178
							getfenv().script = v10178
							v_u_3176 = v10178
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__eq"] = function(_, ...)
							local v10179 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10179
							getfenv().script = v10179
							v_u_3176 = v10179
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end,
						["__len"] = function(_, ...)
							local v10180 = (getfenv(2) or select(2, envPcall(getfenv))).script
							v_u_10151().script = v10180
							getfenv().script = v10180
							v_u_3176 = v10180
							v_u_3178[envTonumber(v_u_888)] = 2919200
						end
					}
					setfenv(0, envSetmetatable({}, v10181))
					setfenv(1, v10173)
					return p_u_1631["..."]
				end
			end
		})({
			["Hyphon"] = "Please stop looking at my stuff!!",
			["Gahhh stop!!"] = "Nuh uh",
			{
				["Hypho1n"] = 29012
			}
		})
	end)(envSetmetatable({}, {
		["__index"] = function(...)
			return {
				["HyperFlowKey"] = "0x9222283"
			}
		end,
		["__newindex"] = function(...) end
	}), "...!: I hate skids!")
end)("create", "hookfunction", getprotos, HyperFlow, getcall, "Cz4a=aGk=", Hyphon_V5, islclosure, "0dcnnu", getfenv, "1uvkliw", deobfuscate_proto, table.concat, "char", "getgc", "0dzqt", string, "\7", "byte", "concat", ooh, Kicking, "1elw65", table, table, "sub", ...)
