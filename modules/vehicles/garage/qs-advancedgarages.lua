local Garage = {}

local function trimPlate(plate)
    if type(plate) ~= 'string' then return '' end
    return plate:match('^%s*(.-)%s*$'):upper()
end

local function isQB()
    return GetResourceState('qb-core') == 'started' or GetResourceState('qbx_core') == 'started'
end

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Garage.IsVehicleOwned(plate)
        return Garage.GetVehicleOwner(plate) ~= nil
    end

    function Garage.GetVehicleOwner(plate)
        local p = trimPlate(plate)
        if exports['qs-advancedgarages'].GetVehicleOwner then
            local owner = exports['qs-advancedgarages']:GetVehicleOwner(p)
            if owner then return owner end
        end
        if not sqlReady() then return nil end
        if isQB() then
            return exports.oxmysql:scalar_async('SELECT citizenid FROM player_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { p })
        end
        return exports.oxmysql:scalar_async('SELECT owner FROM owned_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { p })
    end

    function Garage.IsOwner(src, plate)
        local owner = Garage.GetVehicleOwner(plate)
        if not owner then return false end
        if GetResourceState('qbx_core') == 'started' then
            local p = exports.qbx_core:GetPlayer(src)
            return p and p.PlayerData.citizenid == owner or false
        elseif GetResourceState('qb-core') == 'started' then
            local QBCore = exports['qb-core']:GetCoreObject()
            local p = QBCore.Functions.GetPlayer(src)
            return p and p.PlayerData.citizenid == owner or false
        elseif GetResourceState('es_extended') == 'started' then
            local ESX = exports['es_extended']:getSharedObject()
            local xPlayer = ESX.GetPlayerFromId(src)
            return xPlayer and xPlayer.identifier == owner or false
        end
        return false
    end

    function Garage.GetPlayerVehicles(src)
        if not sqlReady() then return {} end
        if isQB() then
            local id
            if GetResourceState('qbx_core') == 'started' then
                local p = exports.qbx_core:GetPlayer(src)
                id = p and p.PlayerData.citizenid
            else
                local QBCore = exports['qb-core']:GetCoreObject()
                local p = QBCore.Functions.GetPlayer(src)
                id = p and p.PlayerData.citizenid
            end
            if not id then return {} end
            return exports.oxmysql:query_async('SELECT plate, vehicle, garage, state FROM player_vehicles WHERE citizenid = ?', { id }) or {}
        else
            local ESX = exports['es_extended']:getSharedObject()
            local xPlayer = ESX.GetPlayerFromId(src)
            if not xPlayer then return {} end
            return exports.oxmysql:query_async('SELECT plate, vehicle, garage, stored AS state FROM owned_vehicles WHERE owner = ?', { xPlayer.identifier }) or {}
        end
    end

    function Garage.SetVehicleState(plate, state, garageName)
        if not sqlReady() then return false end
        local p = trimPlate(plate)
        if isQB() then
            if garageName then
                exports.oxmysql:update_async('UPDATE player_vehicles SET state = ?, garage = ? WHERE UPPER(TRIM(plate)) = ?', { (state == false and 0 or (state == true and 1 or (tonumber(state) or 1))), garageName, p })
            else
                exports.oxmysql:update_async('UPDATE player_vehicles SET state = ? WHERE UPPER(TRIM(plate)) = ?', { (state == false and 0 or (state == true and 1 or (tonumber(state) or 1))), p })
            end
        else
            if garageName then
                exports.oxmysql:update_async('UPDATE owned_vehicles SET stored = ?, garage = ? WHERE UPPER(TRIM(plate)) = ?', { (state == false and 0 or (state == true and 1 or (tonumber(state) or 1))), garageName, p })
            else
                exports.oxmysql:update_async('UPDATE owned_vehicles SET stored = ? WHERE UPPER(TRIM(plate)) = ?', { (state == false and 0 or (state == true and 1 or (tonumber(state) or 1))), p })
            end
        end
        return true
    end
else
    function Garage.GetPlate(veh)
        if not DoesEntityExist(veh) then return '' end
        return trimPlate(GetVehicleNumberPlateText(veh))
    end

    function Garage.GetVehicleProperties(veh)
        if not DoesEntityExist(veh) then return {} end
        if exports['qs-advancedgarages'].GetVehicleProperties then
            return exports['qs-advancedgarages']:GetVehicleProperties(veh) or {}
        end
        if GetResourceState('qb-core') == 'started' then
            return exports['qb-core']:GetCoreObject().Functions.GetVehicleProperties(veh) or {}
        elseif GetResourceState('es_extended') == 'started' then
            return exports['es_extended']:getSharedObject().Game.GetVehicleProperties(veh) or {}
        end
        return {}
    end

    function Garage.SetVehicleProperties(veh, props)
        if not DoesEntityExist(veh) or not props then return end
        if exports['qs-advancedgarages'].SetVehicleProperties then
            exports['qs-advancedgarages']:SetVehicleProperties(veh, props)
        elseif GetResourceState('qb-core') == 'started' then
            exports['qb-core']:GetCoreObject().Functions.SetVehicleProperties(veh, props)
        elseif GetResourceState('es_extended') == 'started' then
            exports['es_extended']:getSharedObject().Game.SetVehicleProperties(veh, props)
        end
    end
end

return Garage