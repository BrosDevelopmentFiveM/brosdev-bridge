local Phone = {}

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:phone:npwd:mail'):format(GetCurrentResourceName()), function(data)
        local src = source
        Phone.SendMail(src, data)
    end)

    function Phone.GetPhoneNumber(src)
        local data = exports.npwd:getPlayerData({ source = src })
        return data and data.phoneNumber or nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        local number = Phone.GetPhoneNumber(src)
        if not number then return false end
        exports.npwd:emitMessage({
            senderNumber = d.sender or 'System',
            targetNumber = number,
            message = ('%s: %s'):format(d.subject or 'Notification', d.message or ''),
        })
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        TriggerClientEvent(('brosdev-bridge:%s:phone:npwd:notify'):format(GetCurrentResourceName()), src, d)
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:phone:npwd:notify'):format(GetCurrentResourceName()), function(data)
        Phone.SendNotification(data)
    end)

    function Phone.SendMail(data)
        TriggerServerEvent(('brosdev-bridge:%s:phone:npwd:mail'):format(GetCurrentResourceName()), data or {})
    end

    function Phone.SendNotification(data)
        local d = data or {}
        exports.npwd:createNotification({
            notiId = 'brosdev_' .. math.random(1000, 9999),
            content = d.message or d.title or '',
            duration = 4000,
        })
    end
end

return Phone