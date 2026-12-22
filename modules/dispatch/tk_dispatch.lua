local Dispatch = {}

local function buildPayload(data, coords)
    local blip = data.blip or {}
    return {
        title = data.title or 'Dispatch Alert',
        code = data.code or '10-31',
        priority = data.priority or 'Priority 2',
        coords = coords,
        message = data.message or data.title or 'Dispatch Alert',
        jobs = data.jobs or { 'police' },
        blip = {
            sprite = blip.sprite or 161,
            color = blip.color or 1,
            scale = blip.scale or 1.0,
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
        exports.tk_dispatch:addCall(buildPayload(data, coords or vector3(0.0, 0.0, 0.0)))
    end
else
    function Dispatch.SendAlert(data)
        local d = data or {}
        exports.tk_dispatch:addCall(buildPayload(d, d.coords or GetEntityCoords(PlayerPedId())))
    end
end

return Dispatch