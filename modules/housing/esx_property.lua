local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        if exports['esx_property'].GetProperties then
            local owned = {}
            for _, prop in pairs(exports['esx_property']:GetProperties() or {}) do
                if prop.Owner == id then
                    owned[#owned + 1] = prop
                end
            end
            return owned
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        for _, prop in ipairs(Housing.GetPlayerProperties(src)) do
            if prop.Name == propertyId or prop.id == propertyId then
                return true
            end
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id or not exports['esx_property'].GetProperties then return false end
        for _, prop in pairs(exports['esx_property']:GetProperties() or {}) do
            if prop.Name == propertyId or prop.id == propertyId then
                return prop.Keys and prop.Keys[id] == true or false
            end
        end
        return false
    end
else
    function Housing.IsInside()
        return LocalPlayer.state.inProperty ~= nil
    end

    function Housing.GetCurrentProperty()
        return LocalPlayer.state.inProperty
    end
end

return Housing