local Doorlock = {}
local setEvt = (('brosdev-bridge:%s:doorlock:ox:set'):format(GetCurrentResourceName())):format(GetCurrentResourceName())

if IsDuplicityVersion() then
    RegisterNetEvent(setEvt, function(id, locked)
        if not id then return end
        Doorlock.SetState(id, locked)
    end)

    function Doorlock.SetState(id, locked)
        if not id then return false end
        local ok, result = pcall(function()
            local doorId = type(id) == 'string' and (exports.ox_doorlock:getDoorFromName(id) or {}).id or id
            if not doorId then return false end
            exports.ox_doorlock:setDoorState(doorId, locked and 1 or 0)
            return true
        end)
        return ok and result == true
    end

    function Doorlock.GetState(id)
        if not id then return 0 end
        local ok, door = pcall(function()
            return type(id) == 'string' and exports.ox_doorlock:getDoorFromName(id) or exports.ox_doorlock:getDoor(id)
        end)
        return (ok and door and door.state) or 0
    end

    function Doorlock.IsLocked(id)
        return Doorlock.GetState(id) == 1
    end
else
    function Doorlock.SetState(id, locked)
        if not id then return false end
        TriggerServerEvent(setEvt, id, locked == true)
        return true
    end

    function Doorlock.GetClosest()
        local ok, res = pcall(function() return exports.ox_doorlock:getClosestDoor() end)
        return ok and res or nil
    end
end

return Doorlock