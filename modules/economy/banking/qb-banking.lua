local Banking = {}

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        if exports['qb-banking'].GetAccountBalance then
            return exports['qb-banking']:GetAccountBalance(account) or 0
        end
        local acc = exports['qb-banking']:GetAccount(account)
        if type(acc) == 'number' then return acc end
        return acc and (acc.account_balance or acc.balance or acc.amount) or 0
    end

    function Banking.AddAccountMoney(account, amount, reason)
        return exports['qb-banking']:AddMoney(account, amount, reason or 'brosdev-bridge') == true
    end

    function Banking.RemoveAccountMoney(account, amount, reason)
        if Banking.GetAccount(account) < amount then return false end
        return exports['qb-banking']:RemoveMoney(account, amount, reason or 'brosdev-bridge') == true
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