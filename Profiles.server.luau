-- Optional Script in ServerScriptService. One bounded record per player.
local Players=game:GetService("Players")
local store=game:GetService("DataStoreService"):GetDataStore("RaywareSincerity_v1")
local http=game:GetService("HttpService")
local bridge=Instance.new("RemoteFunction")
bridge.Name="SincerityProfiles"
local last={}
Players.PlayerRemoving:Connect(function(p) last[p]=nil end)
bridge.OnServerInvoke=function(player,namespace,index,payload)
    if typeof(namespace)~="string" or #namespace>24 or not namespace:match("^[%w_%-]+$") then return false end
    if typeof(index)~="number" or index%1~=0 or index<0 or index>3 then return false end
    local now=os.clock()
    local quota=last[player] or {tokens=4,time=now}
    quota.tokens=math.min(4,quota.tokens+(now-quota.time)/2)
    quota.time=now
    last[player]=quota
    if quota.tokens<1 then return false end
    quota.tokens=quota.tokens-1
    local id="u"..player.UserId
    local ok,result=pcall(function()
        if payload==nil then
            local records=store:GetAsync(id) or {}
            local bucket=records[namespace] or {}
            if index==0 then
                local slot=bucket["0"] or "0"
                return {slot=slot,profile=slot~="0" and bucket[slot] or nil}
            end
            return bucket[tostring(index)]
        end
        assert(typeof(payload)=="string" and #payload<=16000 and utf8.len(payload))
        if index==0 then
            assert(payload:match("^[0-3]$"))
        else
            local data=http:JSONDecode(payload)
            assert(type(data)=="table" and data.version==1 and type(data.values)=="table")
            assert(data.theme=="Noir" or data.theme=="Halo")
            assert(type(data.key)=="string" and #data.key<=40)
            for k,v in pairs(data.values) do
                assert(type(k)=="string" and #k<=80)
                assert(type(v)=="boolean" or (type(v)=="number" and math.abs(v)<1e12) or (type(v)=="string" and #v<=256))
            end
            for _,axis in ipairs({"x","y"}) do
                local v=data[axis]
                assert(v==nil or (type(v)=="number" and v>=0 and v<=1))
            end
        end
        store:UpdateAsync(id,function(records)
            records=records or {}
            local n=0
            for _ in pairs(records) do n=n+1 end
            assert(records[namespace] or n<12)
            records[namespace]=records[namespace] or {}
            records[namespace][tostring(index)]=payload
            return records
        end)
        return true
    end)
    if not ok then return false end
    return result
end
bridge.Parent=game:GetService("ReplicatedStorage")
