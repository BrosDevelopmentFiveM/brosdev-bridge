local Notify = {}

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return a.title or 'Notification', a.message or a.description or '', a.duration or 5000, a.icon or 'fas fa-bell'
    end
    return d or 'Notification', a or '', c or 5000, 'fas fa-bell'
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        local title, msg, duration, icon = normalizeArgs(a, b, c, d)
        TriggerClientEvent(('brosdev-bridge:%s:notify:qs'):format(GetCurrentResourceName()), src, title, msg, duration, icon)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:notify:qs'):format(GetCurrentResourceName()), function(title, msg, duration, icon)
        exports['qs-interface']:AddNotify(msg, title, duration, icon)
    end)

    function Notify.Send(a, b, c, d)
        local title, msg, duration, icon = normalizeArgs(a, b, c, d)
        exports['qs-interface']:AddNotify(msg, title, duration, icon)
    end
end

return Notify