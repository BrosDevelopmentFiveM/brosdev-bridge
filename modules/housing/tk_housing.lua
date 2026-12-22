local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        if exports.tk_housing.getPlayerProperties then
            return exports.tk_housing:getPlayerProperties(src) or {}
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        if exports.tk_housing.isOwner then
            return exports.tk_housing:isOwner(src, propertyId) == true
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if exports.tk_housing.hasAccess then
            return exports.tk_housing:hasAccess(src, propertyId) == true
        end
        return false
    end
else
    function Housing.IsInside()
        if exports.tk_housing.isInsideProperty then
            return exports.tk_housing:isInsideProperty() == true
        end
        return exports.tk_housing:getInsideProperty() ~= nil
    end

    function Housing.GetCurrentProperty()
        if exports.tk_housing.getInsideProperty then
            return exports.tk_housing:getInsideProperty()
        end
        return nil
    end
end

return Housing