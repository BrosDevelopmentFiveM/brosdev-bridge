local Banking = {}

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        return exports['qb-management']:GetAccount(account) or 0
    end

    function Banking.AddAccountMoney(account, amount)
        exports['qb-management']:AddMoney(account, amount)
        return true
    end

    function Banking.RemoveAccountMoney(account, amount)
        if Banking.GetAccount(account) < amount then return false end
        return exports['qb-management']:RemoveMoney(account, amount) == true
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