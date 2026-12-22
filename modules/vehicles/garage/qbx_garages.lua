local Garage = {}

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
        local res = exports.oxmysql:scalar_async('SELECT 1 FROM player_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { trimPlate(plate) })
        return res ~= nil
    end

    function Garage.GetVehicleOwner(plate)
        if not sqlReady() then return nil end
        return exports.oxmysql:scalar_async('SELECT citizenid FROM player_vehicles WHERE UPPER(TRIM(plate)) = ? LIMIT 1', { trimPlate(plate) })
    end

    function Garage.IsOwner(src, plate)
        local player = exports.qbx_core:GetPlayer(src)
        if not player then return false end
        local owner = Garage.GetVehicleOwner(plate)
        return owner ~= nil and owner == player.PlayerData.citizenid
    end

    function Garage.GetPlayerVehicles(src)
        if not sqlReady() then return {} end
        local player = exports.qbx_core:GetPlayer(src)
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
        if GetResourceState('ox_lib') == 'started' then
            local ok, props = pcall(function() return exports.ox_lib:getVehicleProperties(veh) end)
            if ok and props then return props end
        end
        return {}
    end

    function Garage.SetVehicleProperties(veh, props)
        if not veh or veh == 0 or not DoesEntityExist(veh) or type(props) ~= 'table' then return end
        if GetResourceState('ox_lib') == 'started' then
            pcall(function() exports.ox_lib:setVehicleProperties(veh, props) end)
        end
    end
end

return Garage