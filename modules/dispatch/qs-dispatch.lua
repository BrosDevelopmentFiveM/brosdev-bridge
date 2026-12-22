local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    return {
        job = data.jobs or { 'police' },
        callLocation = coords,
        callCode = { code = data.code or '10-31', snippet = data.title or 'Alert' },
        message = data.message or data.title or 'Dispatch Alert',
        flashes = blip.flashes ~= false,
        image = data.image,
        blip = {
            sprite = blip.sprite or 161,
            scale = blip.scale or 1.2,
            colour = blip.color or 1,
            flashes = blip.flashes ~= false,
            text = data.title or 'Dispatch Alert',
            time = (blip.length or 5) * 60 * 1000,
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
        if not coords then coords = vector3(0.0, 0.0, 0.0) end
        TriggerEvent('qs-dispatch:server:CreateDispatchCall', buildPayload(data, coords))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        local coords = d.coords
        if not coords then
            local info = exports['qs-dispatch']:GetPlayerInfo()
            coords = info and info.coords or GetEntityCoords(PlayerPedId())
        end
        TriggerServerEvent('qs-dispatch:server:CreateDispatchCall', buildPayload(d, coords))
    end
end

return Dispatch