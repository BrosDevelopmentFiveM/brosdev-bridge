local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        if exports['bcs_housing'].GetOwnedHomes then
            return exports['bcs_housing']:GetOwnedHomes(id) or {}
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        if exports['bcs_housing'].isHomeOwner then
            return exports['bcs_housing']:isHomeOwner(src, propertyId) == true
        end
        for _, home in ipairs(Housing.GetPlayerProperties(src)) do
            if home.identifier == propertyId or home.id == propertyId then
                return true
            end
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if exports['bcs_housing'].hasKey then
            return exports['bcs_housing']:hasKey(src, propertyId) == true
        end
        return false
    end
else
    function Housing.IsInside()
        if exports['bcs_housing'].IsInside then
            return exports['bcs_housing']:IsInside() == true
        end
        return LocalPlayer.state.isInsideHome == true
    end

    function Housing.GetCurrentProperty()
        if exports['bcs_housing'].GetCurrentHome then
            return exports['bcs_housing']:GetCurrentHome()
        end
        return LocalPlayer.state.currentHome
    end
end

return Housing