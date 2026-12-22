local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    return {
        job_table = data.jobs or { 'police' },
        coords = coords,
        title = ('%s - %s'):format(data.code or '10-31', data.title or 'Alert'),
        message = data.message or data.title or 'Dispatch Alert',
        flash = blip.flashes and 1 or 0,
        unique_id = tostring(math.random(1000000, 9999999)),
        sound = 1,
        blip = {
            sprite = blip.sprite or 161,
            scale = blip.scale or 1.2,
            colour = blip.color or 1,
            flashes = blip.flashes == true,
            text = ('%s - %s'):format(data.code or '10-31', data.title or 'Alert'),
            time = blip.length or 5,
            radius = blip.radius or 0,
        },
    }
end

if IsDuplicityVersion() then
    function Dispatch.SendAlert(srcOrData, maybeData)
        local src = type(srcOrData) == 'number' and srcOrData or nil
        local data = type(srcOrData) == 'table' and srcOrData or (maybeData or {})
        local coords = data.coords
        if not coords and src then
            local ped = GetPlayerPed(src)
            if ped and ped ~= 0 then coords = GetEntityCoords(ped) end
        end
        TriggerClientEvent('cd_dispatch:AddNotification', -1, buildPayload(data, coords or vector3(0.0, 0.0, 0.0)))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local info = exports['cd_dispatch']:GetPlayerInfo()
        local coords = d.coords or (info and info.coords) or GetEntityCoords(PlayerPedId())
        TriggerServerEvent('cd_dispatch:AddNotification', buildPayload(d, coords))
    end
end

return Dispatch