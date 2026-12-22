local Doorlock = {}

if IsDuplicityVersion() then
    function Doorlock.SetState(id, locked)
        TriggerEvent('qb-doorlock:server:updateState', id, locked == true, false, false, true, false)
        return true
    end

    function Doorlock.GetState()
        return 0
    end

    function Doorlock.IsLocked()
        return false
    end
else
    function Doorlock.SetState(id, locked)
        TriggerServerEvent('qb-doorlock:server:updateState', id, locked == true, false, false, true, false)
    end

    function Doorlock.GetClosest()
        return nil
    end
end

return Doorlock