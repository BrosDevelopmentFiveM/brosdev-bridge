local Billing = {}
local billEvt = (('brosdev-bridge:%s:billing:qb'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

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
    RegisterNetEvent(billEvt, function(target, amount, reason, society)
        local src = source
        if type(amount) ~= 'number' or amount <= 0 then return end
        Billing.CreateInvoice(src, target, amount, reason, society)
    end)

    function Billing.CreateInvoice(a, b, c, d, e, f)
        local sender, target, amount, _, society = parseArgs(a, b, c, d, e, f)
        if not target or type(amount) ~= 'number' or amount <= 0 then return false end
        if not (Bridge and Bridge.SQL and Bridge.SQL.IsReady()) then return false end
        local targetId = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(target)
        if not targetId then return false end
        local senderId = sender and Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(sender) or 'system'
        local senderName = sender and Bridge and Bridge.Framework and Bridge.Framework.GetName and Bridge.Framework.GetName(sender) or 'System'
        Bridge.SQL.Insert('INSERT INTO phone_invoices (citizenid, amount, society, sender, sendercitizenid) VALUES (?, ?, ?, ?, ?)', {
            targetId,
            amount,
            society,
            senderName,
            senderId,
        })
        return true
    end
else
    function Billing.CreateInvoice(a, b, c, d, e)
        local _, target, amount, reason, society = parseArgs(a, b, c, d, e)
        if not target or type(amount) ~= 'number' or amount <= 0 then return false end
        TriggerServerEvent(billEvt, target, amount, reason, society)
        return true
    end
end

return Billing