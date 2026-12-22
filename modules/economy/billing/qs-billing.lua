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
    RegisterNetEvent(('brosdev-bridge:%s:billing:qs'):format(GetCurrentResourceName()), function(target, amount, reason, society, societyLabel)
        local src = source
        Billing.CreateInvoice(src, target, amount, reason, society, societyLabel)
    end)

    function Billing.CreateInvoice(a, b, c, d, e, f)
        local sender, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e, f)
        if not target then return false end
        if exports['qs-billing'].CreateInvoice then
            exports['qs-billing']:CreateInvoice(sender or target, target, reason, amount, society, societyLabel)
            return true
        end
        return false
    end
else
    function Billing.CreateInvoice(a, b, c, d, e)
        local _, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e)
        if not target then return false end
        TriggerServerEvent(('brosdev-bridge:%s:billing:qs'):format(GetCurrentResourceName()), target, amount, reason, society, societyLabel)
        return true
    end
end

return Billing