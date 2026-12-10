local Name = tostring(math.random())
local ClientReplicator = game:GetService("NetworkClient").ClientReplicator
Instance.new("BoolValue", ClientReplicator).Name = Name
local WeakTable = setmetatable({}, {
    __mode = 'v'
})
while task.wait() do
    WeakTable[1] = {}
    WeakTable[2] = ClientReplicator:FindFirstChild(Name)
    
    while WeakTable[1] ~= nil do
        WeakTable[3] = string.rep("A", 9000000)
        WeakTable[3] = nil
        task.wait()
    end
    
    if WeakTable[2] ~= nil then
        print("Detected not sure")
    end
end

--[[local Name = tostring(math.random())
local Chat = game:GetService("Chat")
Instance.new("BoolValue", Chat).Name = Name
local WeakTable = setmetatable({}, {
    __mode = 'v'
})
while task.wait() do
    WeakTable[1] = {}
    WeakTable[2] = Chat:FindFirstChild(Name)
    while WeakTable[1] ~= nil do
    WeakTable[3] = string.rep("ab", 2048)
        WeakTable[3] = nil
        task.wait()
    end
    if WeakTable[2] ~= nil then
        print("Detected not sure")
    end
end]]