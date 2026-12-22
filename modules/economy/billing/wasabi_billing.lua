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
    RegisterNetEvent(('brosdev-bridge:%s:billing:wasabi'):format(GetCurrentResourceName()), function(target, amount, reason, society)
        local src = source
        Billing.CreateInvoice(src, target, amount, reason, society)
    end)

    function Billing.CreateInvoice(a, b, c, d, e, f)
        local sender, target, amount, reason, society = parseArgs(a, b, c, d, e, f)
        if not target then return false end
        exports.wasabi_billing:CreateInvoice({
            target = target,
            amount = amount,
            reason = reason,
            society = society,
            author = sender or target,
        })
        return true
    end
else
    function Billing.CreateInvoice(a, b, c, d, e)
        local _, target, amount, reason, society = parseArgs(a, b, c, d, e)
        if not target then return false end
        TriggerServerEvent(('brosdev-bridge:%s:billing:wasabi'):format(GetCurrentResourceName()), target, amount, reason, society)
        return true
    end
end

return Billing