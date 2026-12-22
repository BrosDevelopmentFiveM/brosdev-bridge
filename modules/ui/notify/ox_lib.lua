local Notify = {}

local function normalizeArgs(a, b, c, d)
    if type(a) == 'table' then
        return {
            title = a.title,
            description = a.message or a.description or '',
            type = a.type or 'info',
            duration = a.duration or 5000,
        }
    end
    return {
        title = d,
        description = a or '',
        type = b or 'info',
        duration = c or 5000,
    }
end

if IsDuplicityVersion() then
    function Notify.Send(src, a, b, c, d)
        TriggerClientEvent('ox_lib:notify', src, normalizeArgs(a, b, c, d))
    end
else
    function Notify.Send(a, b, c, d)
        exports.ox_lib:notify(normalizeArgs(a, b, c, d))
    end
end

return Notify