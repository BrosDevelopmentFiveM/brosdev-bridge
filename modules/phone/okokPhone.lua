local Phone = {}

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:okok:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        if exports['okokPhone'].getPhoneNumberFromSource then
            return exports['okokPhone']:getPhoneNumberFromSource(src)
        end
        return nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        local email = exports['okokPhone'].getEmailAddressFromSource and exports['okokPhone']:getEmailAddressFromSource(src)
        if not email then return false end
        exports['okokPhone']:sendEmail({
            sender = d.sender or 'System',
            recipients = { email },
            subject = d.subject or 'Notification',
            body = d.message or '',
        })
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        exports['okokPhone']:pushNotification(src, {
            app = d.app or 'email',
            title = d.title or 'Notification',
            message = d.message or '',
        })
        return true
    end
else
    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:okok:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        TriggerEvent('okokPhone:Client:pushNotification', {
            app = d.app or 'email',
            title = d.title or 'Notification',
            message = d.message or '',
        })
    end
end

return Phone