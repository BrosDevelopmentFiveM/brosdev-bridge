local Billing = {}

local function parseArgs(a, b, c, d, e, f)
    if type(a) == 'table' then
        return a.sender, a.target, a.amount or 0, a.reason or 'Invoice', a.society or 'police', a.societyLabel or a.society or 'Society'
    end
    if IsDuplicityVersion() then
        return a, b, c or 0, d or 'Invoice', e or 'police', f or e or 'Society'
    end
    return nil, a, b or 0, c or 'Invoice', d or 'police', e or d or 'Society'
end

if IsDuplicityVersion() then
    RegisterNetEvent(('brosdev-bridge:%s:billing:tgg'):format(GetCurrentResourceName()), function(target, amount, reason, society, societyLabel)
        local src = source
        Billing.CreateInvoice(src, target, amount, reason, society, societyLabel)
    end)

    function Billing.CreateInvoice(a, b, c, d, e, f)
        local sender, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e, f)
        if not target then return false end
        local targetId = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(target) or tostring(target)
        local targetName = Bridge and Bridge.Framework and Bridge.Framework.GetName and Bridge.Framework.GetName(target) or GetPlayerName(target)
        local senderId = sender and Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(sender) or 'system'
        local senderName = sender and Bridge and Bridge.Framework and Bridge.Framework.GetName and Bridge.Framework.GetName(sender) or 'System'
        exports['tgg-billing']:CreateInvoice({
            recipientIdentifier = targetId,
            recipientName = targetName,
            senderIdentifier = senderId,
            senderName = senderName,
            senderJob = society,
            senderJobLabel = societyLabel,
            total = amount,
            items = {
                { name = reason, price = amount, quantity = 1 },
            },
        })
        return true
    end
else
    function Billing.CreateInvoice(a, b, c, d, e)
        local _, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e)
        if not target then return false end
        TriggerServerEvent(('brosdev-bridge:%s:billing:tgg'):format(GetCurrentResourceName()), target, amount, reason, society, societyLabel)
        return true
    end
end

return Billing