local Billing = {}

local function formatSociety(society)
    if type(society) ~= 'string' then return 'society_police' end
    if society:sub(1, 8) == 'society_' then return society end
    return 'society_' .. society
end

local function parseArgs(a, b, c, d, e, f)
    if type(a) == 'table' then
        return a.sender, a.target, a.amount or 0, a.reason or 'Invoice', a.society or 'police'
    end
    if IsDuplicityVersion() then
        return a, b, c or 0, d or 'Invoice', e or 'police'
    end
    return nil, a, b or 0, c or 'Invoice', d or 'police'
end

if IsDuplicityVersion() then
    function Billing.CreateInvoice(a, b, c, d, e)
        local sender, target, amount, reason, society = parseArgs(a, b, c, d, e)
        if not target then return false end
        if sender then
            TriggerClientEvent(('brosdev-bridge:%s:billing:esx'):format(GetCurrentResourceName()), sender, target, formatSociety(society), reason, amount)
            return true
        end
        return false
    end
else
    RegisterNetEvent(('brosdev-bridge:%s:billing:esx'):format(GetCurrentResourceName()), function(target, society, reason, amount)
        TriggerServerEvent('esx_billing:sendBill', target, society, reason, amount)
    end)

    function Billing.CreateInvoice(a, b, c, d)
        local _, target, amount, reason, society = parseArgs(a, b, c, d)
        if not target then return false end
        TriggerServerEvent('esx_billing:sendBill', target, formatSociety(society), reason, amount)
        return true
    end
end

return Billing