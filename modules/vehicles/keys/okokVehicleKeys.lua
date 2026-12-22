local Keys = {}

local function resolvePlate(veh, plate)
    if plate and plate ~= '' then return plate:gsub('^%s*(.-)%s*$', '%1') end
    if veh and veh ~= 0 and DoesEntityExist(veh) then
        return GetVehicleNumberPlateText(veh):gsub('^%s*(.-)%s*$', '%1')
    end
    return ''
end

if IsDuplicityVersion() then
    function Keys.GiveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].GiveKeys then
            exports['okokVehicleKeys']:GiveKeys(src, p)
        else
            TriggerClientEvent('okokGarage:GiveKeys', src, p)
        end
        return true
    end

    function Keys.RemoveKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].RemoveKeys then
            exports['okokVehicleKeys']:RemoveKeys(src, p)
        else
            TriggerClientEvent('okokGarage:RemoveKeys', src, p)
        end
        return true
    end

    function Keys.HasKeys(src, veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].HasKeys then
            return exports['okokVehicleKeys']:HasKeys(src, p) == true
        end
        return false
    end
else
    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].GiveKeys then
            exports['okokVehicleKeys']:GiveKeys(p)
        else
            TriggerServerEvent('okokGarage:GiveKeys', p)
        end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].RemoveKeys then
            exports['okokVehicleKeys']:RemoveKeys(p)
        else
            TriggerServerEvent('okokGarage:RemoveKeys', p)
        end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        if GetResourceState('okokVehicleKeys') == 'started' and exports['okokVehicleKeys'].HasKeys then
            return exports['okokVehicleKeys']:HasKeys(p) == true
        end
        return false
    end
end

return Keys