local Doorlock = {}

if IsDuplicityVersion() then
    function Doorlock.SetState() return false end
    function Doorlock.GetState() return 0 end
    function Doorlock.IsLocked() return false end
else
    function Doorlock.SetState() end
    function Doorlock.GetClosest() return nil end
end

return Doorlock