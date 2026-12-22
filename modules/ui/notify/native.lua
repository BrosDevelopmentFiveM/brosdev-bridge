local Notify = {}

local function getMessage(a)
    if type(a) == 'table' then
        return a.message or a.description or ''
    end
    return a or ''
end

if IsDuplicityVersion() then
    function Notify.Send(src, a)
        TriggerClientEvent(('brosdev-bridge:%s:notify:native'):format(GetCurrentResourceName()), src, getMessage(a))
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:notify:native'):format(GetCurrentResourceName()), function(msg)
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(msg)
        EndTextCommandThefeedPostTicker(false, true)
    end)

    function Notify.Send(a)
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(getMessage(a))
        EndTextCommandThefeedPostTicker(false, true)
    end
end

return Notify