local Banking = {}

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        local acc = exports['okokBanking']:GetAccount(account)
        if type(acc) == 'number' then return acc end
        return acc and (acc.value or acc.balance or acc.amount) or 0
    end

    function Banking.AddAccountMoney(account, amount)
        return exports['okokBanking']:AddMoney(account, amount) == true
    end

    function Banking.RemoveAccountMoney(account, amount)
        if Banking.GetAccount(account) < amount then return false end
        return exports['okokBanking']:RemoveMoney(account, amount) == true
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