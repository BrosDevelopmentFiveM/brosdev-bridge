local Doorlock = {}
local setEvt = (('brosdev-bridge:%s:doorlock:rcore:set'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

if IsDuplicityVersion() then
    RegisterNetEvent(setEvt, function(id, locked)
        if not id then return end
        Doorlock.SetState(id, locked)
    end)

    function Doorlock.SetState(id, locked)
        if not id then return false end
        return pcall(function() exports.rcore_doorlock:changeDoorState(id, locked and 1 or 0) end)
    end

    function Doorlock.GetState(id)
        if not id then return 0 end
        local ok, state = pcall(function() return exports.rcore_doorlock:getDoorState(id) end)
        return (ok and state) or 0
    end

    function Doorlock.IsLocked(id)
        local state = Doorlock.GetState(id)
        return state == 1 or state == true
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