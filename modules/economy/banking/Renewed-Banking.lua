local Banking = {}

if IsDuplicityVersion() then
    function Banking.GetAccount(account)
        return exports['Renewed-Banking']:getAccountMoney(account) or 0
    end

    function Banking.AddAccountMoney(account, amount, reason)
        local ok = exports['Renewed-Banking']:addAccountMoney(account, amount)
        if ok and exports['Renewed-Banking'].handleTransaction then
            exports['Renewed-Banking']:handleTransaction(account, 'Account Deposit', amount, reason or 'Deposit', 'System', account, 'deposit')
        end
        return ok == true
    end

    function Banking.RemoveAccountMoney(account, amount, reason)
        if Banking.GetAccount(account) < amount then return false end
        local ok = exports['Renewed-Banking']:removeAccountMoney(account, amount)
        if ok and exports['Renewed-Banking'].handleTransaction then
            exports['Renewed-Banking']:handleTransaction(account, 'Account Withdrawal', amount, reason or 'Withdrawal', account, 'System', 'withdraw')
        end
        return ok == true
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