local Utils = {}

function Utils.Trim(str)
    if type(str) ~= 'string' then return '' end
    return str:match('^%s*(.-)%s*$')
end

function Utils.FormatPlate(plate)
    if type(plate) ~= 'string' then return '' end
    return Utils.Trim(plate):upper()
end

function Utils.Round(num, decimals)
    if type(num) ~= 'number' then return 0 end
    local mult = 10 ^ (decimals or 0)
    return math.floor(num * mult + 0.5) / mult
end

function Utils.DeepCopy(tbl)
    if type(tbl) ~= 'table' then return tbl end
    local copy = {}
    for k, v in pairs(tbl) do
        copy[Utils.DeepCopy(k)] = Utils.DeepCopy(v)
    end
    return copy
end

function Utils.TableCount(tbl)
    if type(tbl) ~= 'table' then return 0 end
    local count = 0
    for _ in pairs(tbl) do
        count = count + 1
    end
    return count
end

function Utils.RandomId(length)
    local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    local len = length or 8
    local res = {}
    for i = 1, len do
        local idx = math.random(1, #chars)
        res[i] = chars:sub(idx, idx)
    end
    return table.concat(res)
end

function Utils.GetDistance(a, b)
    if not a or not b then return math.huge end
    return #(vector3(a.x, a.y, a.z) - vector3(b.x, b.y, b.z))
end

function Utils.SafeExport(resource, method, ...)
    local state = GetResourceState(resource)
    if state ~= 'started' and state ~= 'starting' then
        return false, nil
    end
    local args = table.pack(...)
    local ok, res = pcall(function()
        local exp = exports[resource]
        return exp[method](exp, table.unpack(args, 1, args.n))
    end)
    if not ok then
        if Bridge and Bridge.Config and Bridge.Config.Debug then
            print(('^3[brosdev-bridge] SafeExport(%s:%s) failed: %s^0'):format(tostring(resource), tostring(method), tostring(res)))
        end
        return false, nil
    end
    return true, res
end

function Utils.SafeJsonDecode(str)
    if type(str) ~= 'string' or str == '' then return nil end
    local ok, res = pcall(json.decode, str)
    if not ok then return nil end
    return res
end

if IsDuplicityVersion() then
    function Utils.GetIdentifiers(src)
        local ids = {}
        for _, id in ipairs(GetPlayerIdentifiers(src)) do
            local prefix, value = id:match('^([^:]+):(.+)$')
            if prefix and value then
                ids[prefix] = id
            end
        end
        return ids
    end

    function Utils.CheckVersion(githubRepo)
        return exports['brosdev-bridge']:CheckVersion(GetCurrentResourceName(), githubRepo)
    end
else
    function Utils.LoadModel(model)
        if not model or model == '' then return false end
        local hash = type(model) == 'number' and model or joaat(model)
        if not IsModelInCdimage(hash) then return false end
        RequestModel(hash)
        local timeout = GetGameTimer() + 5000
        while not HasModelLoaded(hash) do
            if GetGameTimer() > timeout then return false end
            Wait(10)
        end
        return hash
    end

    function Utils.UnloadModel(model)
        if not model or model == '' then return end
        local hash = type(model) == 'number' and model or joaat(model)
        if HasModelLoaded(hash) then
            SetModelAsNoLongerNeeded(hash)
        end
    end

    function Utils.LoadAnimDict(dict)
        if type(dict) ~= 'string' or dict == '' then return false end
        if not DoesAnimDictExist(dict) then return false end
        RequestAnimDict(dict)
        local timeout = GetGameTimer() + 5000
        while not HasAnimDictLoaded(dict) do
            if GetGameTimer() > timeout then return false end
            Wait(10)
        end
        return true
    end

    function Utils.LoadPtfx(asset)
        if type(asset) ~= 'string' or asset == '' then return false end
        RequestNamedPtfxAsset(asset)
        local timeout = GetGameTimer() + 5000
        while not HasNamedPtfxAssetLoaded(asset) do
            if GetGameTimer() > timeout then return false end
            Wait(10)
        end
        return true
    end

    function Utils.PlaySound(soundName, soundSet)
        PlaySoundFrontend(-1, soundName or 'SELECT', soundSet or 'HUD_FRONTEND_DEFAULT_SOUNDSET', true)
    end

    function Utils.GetClosestVehicle(coords, maxDist)
        local pos = coords or GetEntityCoords(PlayerPedId())
        local limit = maxDist or 5.0
        local vehicles = GetGamePool('CVehicle')
        local closestVeh, closestDist = 0, limit
        for i = 1, #vehicles do
            local veh = vehicles[i]
            local dist = #(pos - GetEntityCoords(veh))
            if dist < closestDist then
                closestDist = dist
                closestVeh = veh
            end
        end
        return closestVeh, closestDist
    end

    function Utils.GetVehicleBootCoords(veh)
        if not DoesEntityExist(veh) then return nil end
        local bone = GetEntityBoneIndexByName(veh, 'boot')
        if bone ~= -1 then
            return GetWorldPositionOfEntityBone(veh, bone)
        end
        local minDim = GetModelDimensions(GetEntityModel(veh))
        return GetOffsetFromEntityInWorldCoords(veh, 0.0, minDim.y, 0.2)
    end
end

return Utils