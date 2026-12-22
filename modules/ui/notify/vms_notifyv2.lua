local Notify = {}

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return {
            title = a.title or 'Notification',
            description = a.message or a.description or '',
            time = a.duration or 5000,
            preset = a.type,
        }
    end
    return {
        title = d or 'Notification',
        description = a or '',
        time = c or 5000,
        preset = b,
    }
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        TriggerClientEvent(('brosdev-bridge:%s:notify:vms'):format(GetCurrentResourceName()), src, normalizeArgs(a, b, c, d))
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:notify:vms'):format(GetCurrentResourceName()), function(data)
        exports['vms_notifyv2']:Notification(data)
    end)

    function Notify.Send(a, b, c, d)
        exports['vms_notifyv2']:Notification(normalizeArgs(a, b, c, d))
    end
end

return Notify