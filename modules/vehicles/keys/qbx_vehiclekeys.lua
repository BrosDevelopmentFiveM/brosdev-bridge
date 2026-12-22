local Keys = {}

local function trimPlate(plate)
    if type(plate) ~= 'string' then return '' end
    return plate:match('^%s*(.-)%s*$'):upper()
end

local function resolvePlate(veh, plate)
    local p = trimPlate(plate)
    if p ~= '' then return p end
    if veh and veh ~= 0 and DoesEntityExist(veh) then
        return trimPlate(GetVehicleNumberPlateText(veh))
    end
    return ''
end

if IsDuplicityVersion() then
    local function findVehicleByPlate(plate)
        local target = trimPlate(plate)
        if target == '' then return 0 end
        for _, veh in ipairs(GetAllVehicles()) do
            if DoesEntityExist(veh) and trimPlate(GetVehicleNumberPlateText(veh)) == target then
                return veh
            end
        end
        return 0
    end

    function Keys.GiveKeys(src, veh, plate)
        local entity = (veh and veh ~= 0 and DoesEntityExist(veh)) and veh or findVehicleByPlate(plate)
        if entity == 0 then return false end
        local ok = pcall(function() exports.qbx_vehiclekeys:GiveKeys(src, entity) end)
        return ok
    end

    function Keys.RemoveKeys(src, veh, plate)
        local entity = (veh and veh ~= 0 and DoesEntityExist(veh)) and veh or findVehicleByPlate(plate)
        if entity == 0 then return false end
        local ok = pcall(function() exports.qbx_vehiclekeys:RemoveKeys(src, entity) end)
        return ok
    end

    function Keys.HasKeys(src, veh, plate)
        local entity = (veh and veh ~= 0 and DoesEntityExist(veh)) and veh or findVehicleByPlate(plate)
        if entity == 0 then return false end
        local ok, res = pcall(function() return exports.qbx_vehiclekeys:HasKeys(src, entity) == true end)
        return ok and res
    end
else
    local function findVehicleByPlate(plate)
        local target = trimPlate(plate)
        if target == '' then return 0 end
        for _, veh in ipairs(GetGamePool('CVehicle')) do
            if DoesEntityExist(veh) and trimPlate(GetVehicleNumberPlateText(veh)) == target then
                return veh
            end
        end
        return 0
    end

    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then TriggerServerEvent('qb-vehiclekeys:server:AcquireVehicleKeys', p) end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then TriggerServerEvent('qb-vehiclekeys:server:removeKeys', p) end
    end

    function Keys.HasKeys(veh, plate)
        local entity = (veh and veh ~= 0 and DoesEntityExist(veh)) and veh or findVehicleByPlate(plate)
        if entity == 0 then return false end
        local ok, res = pcall(function() return exports.qbx_vehiclekeys:HasKeys(entity) == true end)
        return ok and res
    end
end

return Keys