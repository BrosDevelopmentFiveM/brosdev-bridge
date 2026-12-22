local Phone = {}

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:lb:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        return exports['lb-phone']:GetEquippedPhoneNumber(src)
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        local phone = exports['lb-phone']:GetEquippedPhoneNumber(src)
        if not phone then return false end
        local email = exports['lb-phone']:GetEmailAddress(phone)
        if not email then return false end
        exports['lb-phone']:SendMail({
            to = email,
            sender = d.sender or 'System',
            subject = d.subject or 'Notification',
            message = d.message or '',
        })
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        exports['lb-phone']:SendNotification(src, {
            app = d.app or 'Settings',
            title = d.title or 'Notification',
            content = d.message or '',
        })
        return true
    end
else
    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:lb:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        exports['lb-phone']:SendNotification({
            app = d.app or 'Settings',
            title = d.title or 'Notification',
            content = d.message or '',
        })
    end
end

return Phone