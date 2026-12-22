local Phone = {}

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:yseries:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        if exports.yseries.GetPhoneNumberBySourceId then
            return exports.yseries:GetPhoneNumberBySourceId(src)
        end
        return nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        exports.yseries:SendMail({
            title = d.subject or 'Notification',
            sender = d.sender or 'system@city.com',
            senderDisplayName = d.sender or 'System',
            content = d.message or '',
        }, 'source', src)
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        exports.yseries:SendNotification({
            app = d.app or 'email',
            title = d.title or 'Notification',
            text = d.message or '',
            timeout = 4000,
        }, 'source', src)
        return true
    end
else
    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:yseries:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        if exports.yseries.SendNotification then
            exports.yseries:SendNotification({
                app = d.app or 'email',
                title = d.title or 'Notification',
                text = d.message or '',
                timeout = 4000,
            })
        end
    end
end

return Phone