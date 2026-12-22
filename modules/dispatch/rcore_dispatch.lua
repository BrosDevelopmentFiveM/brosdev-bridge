local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    return {
        code = data.code or '10-31',
        default_priority = data.priority or 'medium',
        coords = coords,
        job = data.jobs or { 'police' },
        text = data.message or data.title or 'Dispatch Alert',
        type = 'alerts',
        blip_time = blip.length or 5,
        blip = {
            sprite = blip.sprite or 161,
            colour = blip.color or 1,
            scale = blip.scale or 1.2,
            text = data.title or 'Dispatch Alert',
            flashes = blip.flashes == true,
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
        TriggerEvent('rcore_dispatch:server:sendAlert', buildPayload(data, coords or vector3(0.0, 0.0, 0.0)))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords or GetEntityCoords(PlayerPedId())
        TriggerServerEvent('rcore_dispatch:server:sendAlert', buildPayload(d, coords))
    end
end

return Dispatch