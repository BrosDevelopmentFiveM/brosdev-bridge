local Notify = {}
local notifyEvt = (('brosdev-bridge:%s:notify:lation'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return {
            title = a.title or 'Notification',
            description = a.message or a.description or '',
            type = a.type or 'info',
            duration = a.duration or 5000,
        }
    end
    return {
        title = d or 'Notification',
        description = a or '',
        type = b or 'info',
        duration = c or 5000,
    }
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        if not src or src <= 0 then return end
        TriggerClientEvent(notifyEvt, src, normalizeArgs(a, b, c, d))
    end
else
    RegisterNetEvent(notifyEvt, function(data)
        pcall(function() exports.lation_ui:notify(data) end)
    end)

    function Notify.Send(a, b, c, d)
        pcall(function() exports.lation_ui:notify(normalizeArgs(a, b, c, d)) end)
    end
end

return Notify