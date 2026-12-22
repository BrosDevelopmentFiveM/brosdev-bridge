local Banking = {}

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        local acc = exports['qs-banking']:GetAccount(account)
        if type(acc) == 'number' then return acc end
        return acc and (acc.balance or acc.amount) or 0
    end

    function Banking.AddAccountMoney(account, amount)
        if exports['qs-banking'].AddMoneyToSociety then
            return exports['qs-banking']:AddMoneyToSociety(account, amount) == true
        end
        return exports['qs-banking']:AddMoney(account, amount) == true
    end

    function Banking.RemoveAccountMoney(account, amount)
        if Banking.GetAccount(account) < amount then return false end
        if exports['qs-banking'].RemoveMoneyFromSociety then
            return exports['qs-banking']:RemoveMoneyFromSociety(account, amount) == true
        end
        return exports['qs-banking']:RemoveMoney(account, amount) == true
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