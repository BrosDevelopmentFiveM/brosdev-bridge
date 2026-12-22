local Notify = {}

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return a.type or 'info', a.title or 'Notification', a.message or a.description or '', a.duration or 5000
    end
    return b or 'info', d or 'Notification', a or '', c or 5000
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        local nType, title, msg, duration = normalizeArgs(a, b, c, d)
        TriggerClientEvent(('brosdev-bridge:%s:notify:BrosDev'):format(GetCurrentResourceName()), src, nType, title, msg, duration)
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:notify:BrosDev'):format(GetCurrentResourceName()), function(nType, title, msg, duration)
        exports['BrosDev_notify']:BrosDev_notify(nType, title, msg, duration)
    end)

    function Notify.Send(a, b, c, d)
        local nType, title, msg, duration = normalizeArgs(a, b, c, d)
        exports['BrosDev_notify']:BrosDev_notify(nType, title, msg, duration)
    end
end

return Notify