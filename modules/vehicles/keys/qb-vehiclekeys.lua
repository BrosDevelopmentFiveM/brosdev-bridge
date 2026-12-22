local Keys = {}

local function resolvePlate(veh, plate)
    if type(plate) == 'string' and plate ~= '' then return plate:gsub('^%s*(.-)%s*$', '%1'):upper() end
    if veh and veh ~= 0 and DoesEntityExist(veh) then
        local txt = GetVehicleNumberPlateText(veh)
        return txt and txt:gsub('^%s*(.-)%s*$', '%1'):upper() or ''
    end
    return ''
end

if IsDuplicityVersion() then
    function Keys.GiveKeys(src, veh, plate)
        if not src or src <= 0 then return false end
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return pcall(function() exports['qb-vehiclekeys']:GiveKeys(src, p) end)
    end

    function Keys.RemoveKeys(src, veh, plate)
        if not src or src <= 0 then return false end
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        return pcall(function() exports['qb-vehiclekeys']:RemoveKeys(src, p) end)
    end

    function Keys.HasKeys(src, veh, plate)
        if not src or src <= 0 then return false end
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        local ok, res = pcall(function() return exports['qb-vehiclekeys']:HasKeys(src, p) == true end)
        return ok and res
    end
else
    function Keys.GiveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then
            TriggerEvent('vehiclekeys:client:SetOwner', p)
        end
    end

    function Keys.RemoveKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p ~= '' then
            TriggerEvent('qb-vehiclekeys:client:RemoveKeys', p)
        end
    end

    function Keys.HasKeys(veh, plate)
        local p = resolvePlate(veh, plate)
        if p == '' then return false end
        local ok, res = pcall(function() return exports['qb-vehiclekeys']:HasKeys(p) == true end)
        return ok and res
    end
end

return Keys