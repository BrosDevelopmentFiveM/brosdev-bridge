local Dispatch = {}

if IsDuplicityVersion() then
    function Dispatch.SendAlert(srcOrData, maybeData)
        local src = type(srcOrData) == 'number' and srcOrData or nil
        local data = type(srcOrData) == 'table' and srcOrData or (maybeData or {})
        local coords = data.coords
        if not coords and src then
            local ped = GetPlayerPed(src)
            if ped and ped ~= 0 then coords = GetEntityCoords(ped) end
        end
        coords = coords or vector3(0.0, 0.0, 0.0)
        local blip = data.blip or {}
        local jobs = type(data.jobs) == 'table' and data.jobs or { data.jobs or 'police' }
        for _, job in ipairs(jobs) do
            pcall(function()
                exports['core_dispatch']:addCall(
                    data.code or '10-31',
                    data.message or data.title or 'Dispatch Alert',
                    { { icon = 'fa-exclamation-triangle', info = data.title or 'Alert' } },
                    { coords.x, coords.y, coords.z },
                    job,
                    (blip.length or 5) * 60 * 1000,
                    blip.sprite or 161,
                    blip.color or 1
                )
            end)
        end
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords or GetEntityCoords(PlayerPedId())
        local blip = d.blip or {}
        local jobs = type(d.jobs) == 'table' and d.jobs or { d.jobs or 'police' }
        for _, job in ipairs(jobs) do
            pcall(function()
                exports['core_dispatch']:addCall(
                    d.code or '10-31',
                    d.message or d.title or 'Dispatch Alert',
                    { { icon = 'fa-exclamation-triangle', info = d.title or 'Alert' } },
                    { coords.x, coords.y, coords.z },
                    job,
                    (blip.length or 5) * 60 * 1000,
                    blip.sprite or 161,
                    blip.color or 1
                )
            end)
        end
    end
end

return Dispatch