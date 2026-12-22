local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail(src, minutes)
        exports.tk_jail:jail(src, minutes or 5)
        return true
    end

    function Prison.Unjail(src)
        exports.tk_jail:unjail(src)
        return true
    end

    function Prison.IsJailed(src)
        if exports.tk_jail.getJailTime then
            return (exports.tk_jail:getJailTime(src) or 0) > 0
        end
        return false
    end
else
    function Prison.IsJailed()
        if exports.tk_jail.getJailTime then
            return (exports.tk_jail:getJailTime() or 0) > 0
        end
        return false
    end
end

return Prison