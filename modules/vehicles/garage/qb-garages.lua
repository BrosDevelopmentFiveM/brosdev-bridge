local Garage = {}
local cachedQB

local function getQB()
    if cachedQB then return cachedQB end
    local ok, obj = pcall(function() return exports['qb-core']:GetCoreObject() end)
    if ok and obj then cachedQB = obj end
    return cachedQB
end

local function trimPlate(plate)
    if type(plate) ~= 'string' then return '' end
    return plate:match('^%s*(.-)%s*$'):upper()
end

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Garage.IsVehicleOwned(plate)
        if not sqlReady() then return false end
        local p = trimPlate(plate)
        if p == '' then return false end
        local res = exports.oxmysql:scalar_async('SELECT 1 FROM player_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { p })
        return res ~= nil
    end

    function Garage.GetVehicleOwner(plate)
        if not sqlReady() then return nil end
        local p = trimPlate(plate)
        if p == '' then return nil end
        return exports.oxmysql:scalar_async('SELECT citizenid FROM player_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { p })
    end

    function Garage.IsOwner(src, plate)
        local QBCore = getQB()
        local player = QBCore and QBCore.Functions.GetPlayer(src)
        if not player then return false end
        local owner = Garage.GetVehicleOwner(plate)
        return owner ~= nil and owner == player.PlayerData.citizenid
    end

    function Garage.GetPlayerVehicles(src)
        if not sqlReady() then return {} end
        local QBCore = getQB()
        local player = QBCore and QBCore.Functions.GetPlayer(src)
        if not player then return {} end
        return exports.oxmysql:query_async('SELECT plate, vehicle, garage, state FROM player_vehicles WHERE citizenid = ?', { player.PlayerData.citizenid }) or {}
    end

    function Garage.SetVehicleState(plate, state, garageName)
        if not sqlReady() then return false end
        local p = trimPlate(plate)
        if p == '' then return false end
        local st = state == false and 0 or (state == true and 1 or (tonumber(state) or 1))
        if garageName then
            exports.oxmysql:update_async('UPDATE player_vehicles SET state = ?, garage = ? WHERE UPPER(TRIM(plate)) = ?', { st, garageName, p })
        else
            exports.oxmysql:update_async('UPDATE player_vehicles SET state = ? WHERE UPPER(TRIM(plate)) = ?', { st, p })
        end
        return true
    end
else
    function Garage.GetPlate(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return '' end
        return trimPlate(GetVehicleNumberPlateText(veh))
    end

    function Garage.GetVehicleProperties(veh)
        if not veh or veh == 0 or not DoesEntityExist(veh) then return {} end
        local QBCore = getQB()
        if not QBCore then return {} end
        local ok, props = pcall(function() return QBCore.Functions.GetVehicleProperties(veh) end)
        return (ok and props) or {}
    end

    function Garage.SetVehicleProperties(veh, props)
        if not veh or veh == 0 or not DoesEntityExist(veh) or type(props) ~= 'table' then return end
        local QBCore = getQB()
        if not QBCore then return end
        pcall(function() QBCore.Functions.SetVehicleProperties(veh, props) end)
    end
end

return Garage