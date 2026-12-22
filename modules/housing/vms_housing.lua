local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        if exports['vms_housing'].GetPlayerProperties then
            return exports['vms_housing']:GetPlayerProperties(src) or {}
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        if exports['vms_housing'].IsPropertyOwner then
            return exports['vms_housing']:IsPropertyOwner(src, propertyId) == true
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if exports['vms_housing'].HasPropertyKey then
            return exports['vms_housing']:HasPropertyKey(src, propertyId) == true
        end
        return false
    end
else
    function Housing.IsInside()
        if exports['vms_housing'].IsInsideProperty then
            return exports['vms_housing']:IsInsideProperty() == true
        end
        return LocalPlayer.state.insideProperty ~= nil
    end

    function Housing.GetCurrentProperty()
        if exports['vms_housing'].GetCurrentProperty then
            return exports['vms_housing']:GetCurrentProperty()
        end
        return LocalPlayer.state.insideProperty
    end
end

return Housing