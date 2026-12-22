local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail(src, minutes, reason)
        exports.rcore_prison:Jail(src, minutes or 5, reason or 'Jailed')
        return true
    end

    function Prison.Unjail(src)
        exports.rcore_prison:Unjail(src)
        return true
    end

    function Prison.IsJailed(src)
        if exports.rcore_prison.IsPrisoner then
            return exports.rcore_prison:IsPrisoner(src) == true
        end
        return Player(src).state.isPrisoner == true
    end
else
    function Prison.IsJailed()
        if exports.rcore_prison.IsPrisoner then
            return exports.rcore_prison:IsPrisoner() == true
        end
        return LocalPlayer.state.isPrisoner == true
    end
end

return Prison