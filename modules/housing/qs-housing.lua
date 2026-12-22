local Housing = {}

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Housing.GetPlayerProperties(src)
        if not sqlReady() then return {} end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        return exports.oxmysql:query_async('SELECT house AS id, citizenid FROM player_houses WHERE citizenid = ?', { id }) or {}
    end

    function Housing.IsOwner(src, propertyId)
        if not sqlReady() or not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        local res = exports.oxmysql:scalar_async('SELECT 1 FROM player_houses WHERE house = ? AND citizenid = ? LIMIT 1', { propertyId, id })
        return res ~= nil
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if not sqlReady() or not propertyId then return false end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return false end
        local keyholders = exports.oxmysql:scalar_async('SELECT keyholders FROM player_houses WHERE house = ? LIMIT 1', { propertyId })
        if not keyholders then return false end
        local list = type(keyholders) == 'string' and json.decode(keyholders) or keyholders
        for _, cid in pairs(list or {}) do
            if cid == id then return true end
        end
        return false
    end
else
    function Housing.IsInside()
        if exports['qs-housing'].isInHouse then
            return exports['qs-housing']:isInHouse() == true
        end
        return LocalPlayer.state.inHouse == true
    end

    function Housing.GetCurrentProperty()
        if exports['qs-housing'].getCurrentHouse then
            return exports['qs-housing']:getCurrentHouse()
        end
        return LocalPlayer.state.currentHouse
    end
end

return Housing