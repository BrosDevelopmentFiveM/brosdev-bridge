local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    return {
        title = data.title or 'Dispatch Alert',
        code = data.code or '10-31',
        message = data.message or data.title or 'Dispatch Alert',
        coords = coords,
        jobs = data.jobs or { 'police' },
        blip = {
            sprite = blip.sprite or 161,
            color = blip.color or 1,
            scale = blip.scale or 1.0,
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
        local payload = buildPayload(data, coords or vector3(0.0, 0.0, 0.0))
        local ok = pcall(function() exports['tgiann-dispatch']:SendAlert(src, payload) end)
        if not ok then
            pcall(function() exports['tgiann-dispatch']:CustomAlert(payload) end)
        end
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local payload = buildPayload(d, d.coords or GetEntityCoords(PlayerPedId()))
        local ok = pcall(function() exports['tgiann-dispatch']:SendAlert(payload) end)
        if not ok then
            pcall(function() exports['tgiann-dispatch']:CustomAlert(payload) end)
        end
    end
end

return Dispatch