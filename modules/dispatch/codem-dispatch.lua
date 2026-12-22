local Dispatch = {}

local function buildPayload(data, coords)
    return {
        type = data.type or 'Robbery',
        header = data.title or 'Dispatch Alert',
        text = data.message or data.title or 'Dispatch Alert',
        code = data.code or '10-31',
        coords = coords,
        job = data.jobs or { 'police' },
    }
end

if IsDuplicityVersion() then
    function Dispatch.SendAlert(srcOrData, maybeData)
        local src = type(srcOrData) == 'number' and srcOrData or nil
        local data = type(srcOrData) == 'table' and srcOrData or (maybeData or {})
        local target = src or tonumber(GetPlayers()[1])
        if target then
            TriggerClientEvent(('brosdev-bridge:%s:dispatch:codem'):format(GetCurrentResourceName()), target, data)
        end
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:dispatch:codem'):format(GetCurrentResourceName()), function(data)
        Dispatch.SendAlert(data)
    end)

    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords or GetEntityCoords(PlayerPedId())
        exports['codem-dispatch']:CustomDispatch(buildPayload(d, coords))
    end
end

return Dispatch