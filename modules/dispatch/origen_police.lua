local Dispatch = {}

local function buildPayload(data, coords)
    return {
        coords = coords,
        title = data.title or 'Dispatch Alert',
        type = data.type or 'GENERAL',
        message = data.message or data.title or 'Dispatch Alert',
        job = data.jobs or { 'police' },
        metadata = data.metadata or { code = data.code or '10-31' },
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
        exports['origen_police']:SendAlert(buildPayload(data, coords or vector3(0.0, 0.0, 0.0)))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords or GetEntityCoords(PlayerPedId())
        TriggerServerEvent('origen_police:server:SendAlert', buildPayload(d, coords))
    end
end

return Dispatch