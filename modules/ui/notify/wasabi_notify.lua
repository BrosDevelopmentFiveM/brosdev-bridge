local Notify = {}

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return a.title or 'Notification', a.message or a.description or '', a.duration or 5000, a.type or 'info'
    end
    return d or 'Notification', a or '', c or 5000, b or 'info'
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        local title, msg, duration, nType = normalizeArgs(a, b, c, d)
        TriggerClientEvent(('brosdev-bridge:%s:notify:wasabi'):format(GetCurrentResourceName()), src, title, msg, duration, nType)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:notify:wasabi'):format(GetCurrentResourceName()), function(title, msg, duration, nType)
        exports.wasabi_notify:notify(title, msg, duration, nType, true)
    end)

    function Notify.Send(a, b, c, d)
        local title, msg, duration, nType = normalizeArgs(a, b, c, d)
        exports.wasabi_notify:notify(title, msg, duration, nType, true)
    end
end

return Notify