local Phone = {}

if IsDuplicityVersion() then
    function Phone.GetPhoneNumber(src)
        if GetResourceState('qb-core') == 'started' then
            local p = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src)
            return p and p.PlayerData.charinfo and p.PlayerData.charinfo.phone or nil
        end
        return nil
    end

    function Phone.SendMail(src, data)
        local d = data or {}
        TriggerClientEvent(('brosdev-bridge:%s:phone:qb:mail'):format(GetCurrentResourceName()), src, {
            sender = d.sender or 'System',
            subject = d.subject or 'Notification',
            message = d.message or '',
        })
        return true
    end

    function Phone.SendNotification(src, data)
        local d = data or {}
        TriggerClientEvent('qb-phone:client:CustomNotification', src, d.title or 'Notification', d.message or '', 'fas fa-bell', '#2196F3', 4000)
        return true
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:phone:qb:mail'):format(GetCurrentResourceName()), function(mailData)
        TriggerServerEvent('qb-phone:server:sendNewMail', mailData)
    end)

    function Phone.SendMail(data)
        local d = data or {}
        TriggerServerEvent('qb-phone:server:sendNewMail', {
            sender = d.sender or 'System',
            subject = d.subject or 'Notification',
            message = d.message or '',
        })
    end

    function Phone.SendNotification(data)
        local d = data or {}
        TriggerEvent('qb-phone:client:CustomNotification', d.title or 'Notification', d.message or '', 'fas fa-bell', '#2196F3', 4000)
    end
end

return Phone