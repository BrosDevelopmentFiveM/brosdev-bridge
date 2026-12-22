local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        if exports.nolag_properties.GetAllProperties then
            return exports.nolag_properties:GetAllProperties(id) or {}
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        for _, prop in ipairs(Housing.GetPlayerProperties(src)) do
            if prop.id == propertyId and prop.owner == id then
                return true
            end
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if not propertyId then return false end
        if exports.nolag_properties.HasKey then
            return exports.nolag_properties:HasKey(src, propertyId) == true
        end
        return Housing.IsOwner(src, propertyId)
    end
else
    function Housing.IsInside()
        if exports.nolag_properties.GetInsideProperty then
            return exports.nolag_properties:GetInsideProperty() ~= nil
        end
        return LocalPlayer.state.insideProperty ~= nil
    end

    function Housing.GetCurrentProperty()
        if exports.nolag_properties.GetInsideProperty then
            return exports.nolag_properties:GetInsideProperty()
        end
        return LocalPlayer.state.insideProperty
    end
end

return Housing