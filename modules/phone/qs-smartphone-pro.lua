local Phone = {}
local res = GetResourceState('qs-smartphone-pro') == 'started' and 'qs-smartphone-pro' or 'qs-smartphone'

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:qs:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        if exports[res].GetPhoneNumberFromIdentifier then
            local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
            if id then return exports[res]:GetPhoneNumberFromIdentifier(id) end
        end
        return nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        local mailData = {
            sender = d.sender or 'System',
            subject = d.subject or 'Notification',
            message = d.message or '',
        }
        if exports[res].SendNewMail then
            exports[res]:SendNewMail(src, mailData)
        else
            TriggerClientEvent('qs-smartphone:client:sendNewMail', src, mailData)
        end
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        if exports[res].SendNotification then
            exports[res]:SendNotification(src, d.title or 'Notification', d.message or '', d.app or 'mail')
        else
            TriggerClientEvent('qs-smartphone:client:notify', src, {
                title = d.title or 'Notification',
                text = d.message or '',
                app = d.app or 'mail',
            })
        end
        return true
    end
else
    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:qs:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        if exports[res].SendNotification then
            exports[res]:SendNotification(d.title or 'Notification', d.message or '', d.app or 'mail')
        end
    end
end

return Phone