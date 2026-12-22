local Doorlock = {}
local setEvt = (('brosdev-bridge:%s:doorlock:jaksam:set'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

if IsDuplicityVersion() then
    RegisterNetEvent(setEvt, function(id, locked)
        if not id then return end
        Doorlock.SetState(id, locked)
    end)

    function Doorlock.SetState(id, locked)
        if not id then return false end
        return pcall(function() exports['doors_creator']:setDoorState(id, locked and 1 or 0) end)
    end

    function Doorlock.GetState(id)
        if not id then return 0 end
        local ok, res = pcall(function() return exports['doors_creator']:isDoorLocked(id) end)
        return (ok and res) and 1 or 0
    end

    function Doorlock.IsLocked(id)
        if not id then return false end
        local ok, res = pcall(function() return exports['doors_creator']:isDoorLocked(id) end)
        return ok and res == true
    end
else
    function Doorlock.SetState(id, locked)
        if not id then return false end
        TriggerServerEvent(setEvt, id, locked == true)
        return true
    end

    function Doorlock.GetClosest()
        return nil
    end
end

return Doorlock