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
    function Billing.CreateInvoice(a, b, c, d, e, f)
        local sender, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e, f)
        if not target then return false end
        if exports['okokBilling'].AddInvoice then
            exports['okokBilling']:AddInvoice(target, amount, reason, society, societyLabel, sender)
            return true
        end
        if sender then
            TriggerClientEvent(('brosdev-bridge:%s:billing:okok'):format(GetCurrentResourceName()), sender, target, amount, reason, society, societyLabel)
            return true
        end
        return false
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:billing:okok'):format(GetCurrentResourceName()), function(target, amount, reason, society, societyLabel)
        TriggerServerEvent('okokBilling:CreateCustomInvoice', target, amount, reason, societyLabel, society, societyLabel)
    end)

    function Billing.CreateInvoice(a, b, c, d, e)
        local _, target, amount, reason, society, societyLabel = parseArgs(a, b, c, d, e)
        if not target then return false end
        TriggerServerEvent('okokBilling:CreateCustomInvoice', target, amount, reason, societyLabel, society, societyLabel)
        return true
    end
end

return Billing