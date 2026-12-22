local Banking = {}

local function formatSociety(account)
    if type(account) ~= 'string' then return '' end
    if account:sub(1, 8) == 'society_' then return account end
    return 'society_' .. account
end

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        if GetResourceState('esx_addonaccount') ~= 'started' then return 0 end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(0) end
        end)
        TriggerEvent('esx_addonaccount:getSharedAccount', formatSociety(account), function(acc)
            if not done then done = true p:resolve(acc and acc.money or 0) end
        end)
        return Citizen.Await(p)
    end

    function Banking.AddAccountMoney(account, amount)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        if GetResourceState('esx_addonaccount') ~= 'started' then return false end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(false) end
        end)
        TriggerEvent('esx_addonaccount:getSharedAccount', formatSociety(account), function(acc)
            if done then return end
            done = true
            if acc then
                acc.addMoney(amount)
                p:resolve(true)
            else
                p:resolve(false)
            end
        end)
        return Citizen.Await(p)
    end

    function Banking.RemoveAccountMoney(account, amount)
        if type(amount) ~= 'number' or amount <= 0 then return false end
        if GetResourceState('esx_addonaccount') ~= 'started' then return false end
        local p = promise.new()
        local done = false
        SetTimeout(5000, function()
            if not done then done = true p:resolve(false) end
        end)
        TriggerEvent('esx_addonaccount:getSharedAccount', formatSociety(account), function(acc)
            if done then return end
            done = true
            if acc and acc.money >= amount then
                acc.removeMoney(amount)
                p:resolve(true)
            else
                p:resolve(false)
            end
        end)
        return Citizen.Await(p)
    end

    function Banking.AddPlayerMoney(src, amount, reason)
        if Bridge and Bridge.Framework and Bridge.Framework.AddMoney then
            return Bridge.Framework.AddMoney(src, 'bank', amount, reason)
        end
        return false
    end

    function Banking.RemovePlayerMoney(src, amount, reason)
        if Bridge and Bridge.Framework and Bridge.Framework.RemoveMoney then
            return Bridge.Framework.RemoveMoney(src, 'bank', amount, reason)
        end
        return false
    end
end

return Banking