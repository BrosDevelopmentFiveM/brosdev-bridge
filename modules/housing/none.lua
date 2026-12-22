local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties() return {} end
    function Housing.IsOwner() return false end
    function Housing.HasAccess() return false end
else
    function Housing.IsInside() return false end
    function Housing.GetCurrentProperty() return nil end
end

return Housing