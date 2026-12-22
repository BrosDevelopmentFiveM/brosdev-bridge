local Housing = {}

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Housing.GetPlayerProperties(src)
        if not sqlReady() then return {} end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        return exports.oxmysql:query_async('SELECT property_id AS id, street, apartment, owner_citizenid FROM properties WHERE owner_citizenid = ?', { id }) or {}
    end

    function Housing.IsOwner(src, propertyId)
        if not sqlReady() or not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        local res = exports.oxmysql:scalar_async('SELECT 1 FROM properties WHERE property_id = ? AND owner_citizenid = ? LIMIT 1', { propertyId, id })
        return res ~= nil
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if not sqlReady() or not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        local access = exports.oxmysql:scalar_async('SELECT has_access FROM properties WHERE property_id = ? LIMIT 1', { propertyId })
        if not access then return false end
        local list = type(access) == 'string' and json.decode(access) or access
        for _, cid in pairs(list or {}) do
            if cid == id then return true end
        end
        return false
    end
else
    function Housing.IsInside()
        if exports['ps-housing'].IsInProperty then
            return exports['ps-housing']:IsInProperty() == true
        end
        return LocalPlayer.state.insideProperty ~= nil
    end

    function Housing.GetCurrentProperty()
        if exports['ps-housing'].GetCurrentProperty then
            return exports['ps-housing']:GetCurrentProperty()
        end
        return LocalPlayer.state.insideProperty
    end
end

return Housing