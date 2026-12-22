local Dispatch = {}

local function buildAlert(data)
    local blip = data.blip or {}
    return {
        coords = data.coords,
        message = data.message or data.title or 'Dispatch Alert',
        dispatchCode = data.code or '10-31',
        description = data.title or data.message or 'Alert',
        radius = blip.radius or 0,
        sprite = blip.sprite or 161,
        color = blip.color or 1,
        scale = blip.scale or 1.0,
        length = blip.length or 3,
        jobs = data.jobs or { 'leo' },
    }
end

if IsDuplicityVersion() then
    function Dispatch.SendAlert(srcOrData, maybeData)
        local src = type(srcOrData) == 'number' and srcOrData or nil
        local data = type(srcOrData) == 'table' and srcOrData or (maybeData or {})
        local target = src or tonumber(GetPlayers()[1])
        if target then
            TriggerClientEvent(('brosdev-bridge:%s:dispatch:ps'):format(GetCurrentResourceName()), target, data)
        end
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:dispatch:ps'):format(GetCurrentResourceName()), function(data)
        Dispatch.SendAlert(data)
    end)

    function Dispatch.SendAlert(data)
        local d = data or {}
        if not d.coords then d.coords = GetEntityCoords(PlayerPedId()) end
        exports['ps-dispatch']:CustomAlert(buildAlert(d))
    end
end

return Dispatch