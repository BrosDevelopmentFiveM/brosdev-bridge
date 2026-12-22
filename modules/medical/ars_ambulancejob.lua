local Medical = {}

if IsDuplicityVersion() then
    function Medical.IsDead(src)
        return Player(src).state.dead == true
    end

    function Medical.Revive(src)
        TriggerClientEvent('ars_ambulancejob:healPlayer', src, { revive = true })
    end

    function Medical.Heal(src)
        TriggerClientEvent('ars_ambulancejob:healPlayer', src, { heal = true })
    end
else
    function Medical.IsDead()
        if exports.ars_ambulancejob.isDead then
            return exports.ars_ambulancejob:isDead() == true
        end
        return LocalPlayer.state.dead == true
    end

    function Medical.Revive()
        TriggerEvent('ars_ambulancejob:healPlayer', { revive = true })
    end

    function Medical.Heal()
        TriggerEvent('ars_ambulancejob:healPlayer', { heal = true })
    end
end

return Medical