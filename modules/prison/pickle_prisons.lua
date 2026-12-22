local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail(src, minutes)
        exports.pickle_prisons:JailPlayer(src, minutes or 5, 'default')
        return true
    end

    function Prison.Unjail(src)
        exports.pickle_prisons:UnjailPlayer(src)
        return true
    end

    function Prison.IsJailed(src)
        if exports.pickle_prisons.GetPrisonerData then
            return exports.pickle_prisons:GetPrisonerData(src) ~= nil
        end
        return Player(src).state.inPrison == true
    end
else
    function Prison.IsJailed()
        return LocalPlayer.state.inPrison == true
    end
end

return Prison