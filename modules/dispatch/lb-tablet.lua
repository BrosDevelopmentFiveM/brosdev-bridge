local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    local job = type(data.jobs) == 'table' and data.jobs[1] or (data.jobs or 'police')
    return {
        priority = data.priority or 'medium',
        code = data.code or '10-31',
        title = data.title or 'Dispatch Alert',
        description = data.message or data.title or 'Dispatch Alert',
        location = {
            label = data.location or data.title or 'Unknown Location',
            coords = { x = coords.x, y = coords.y },
        },
        time = (blip.length or 5) * 60,
        job = job,
        blip = {
            sprite = blip.sprite or 161,
            color = blip.color or 1,
            size = blip.scale or 1.2,
            label = data.title or 'Dispatch Alert',
        },
    }
end

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:dispatch:lbtablet'):format(GetCurrentResourceName()), function(data, coords)
        exports['lb-tablet']:AddDispatch(buildPayload(data or {}, coords or vector3(0.0, 0.0, 0.0)))
    end)

    function Dispatch.SendAlert(srcOrData, maybeData)
        local src = type(srcOrData) == 'number' and srcOrData or nil
        local data = type(srcOrData) == 'table' and srcOrData or (maybeData or {})
        local coords = data.coords
        if not coords and src then
            local ped = GetPlayerPed(src)
            if ped and ped ~= 0 then coords = GetEntityCoords(ped) end
        end
        exports['lb-tablet']:AddDispatch(buildPayload(data, coords or vector3(0.0, 0.0, 0.0)))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords or GetEntityCoords(PlayerPedId())
        TriggerServerEvent(('brosdev-bridge:%s:dispatch:lbtablet'):format(GetCurrentResourceName()), d, coords)
    end
end

return Dispatch