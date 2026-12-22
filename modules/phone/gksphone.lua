local Phone = {}

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:gks:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        if exports['gksphone'].GetPhoneBySource then
            return exports['gksphone']:GetPhoneBySource(src)
        end
        return nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        exports['gksphone']:SendNewMail(src, {
            sender = d.sender or 'System',
            image = '/html/img/icons/mail.png',
            subject = d.subject or 'Notification',
            message = d.message or '',
        })
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        exports['gksphone']:SendNotification(src, {
            title = d.title or 'Notification',
            message = d.message or '',
            img = '/html/img/icons/messages.png',
        })
        return true
    end
else
    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:gks:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        exports['gksphone']:Notification({
            title = d.title or 'Notification',
            message = d.message or '',
            img = '/html/img/icons/messages.png',
        })
    end
end

return Phone