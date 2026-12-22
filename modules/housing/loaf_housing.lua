local Housing = {}

if IsDuplicityVersion() then
    function Housing.GetPlayerProperties(src)
        if exports.loaf_housing.GetOwnedHouses then
            return exports.loaf_housing:GetOwnedHouses(src) or {}
        end
        return {}
    end

    function Housing.IsOwner(src, propertyId)
        if not propertyId then return false end
        if exports.loaf_housing.IsOwner then
            return exports.loaf_housing:IsOwner(src, propertyId) == true
        end
        for _, house in ipairs(Housing.GetPlayerProperties(src)) do
            if house == propertyId or (type(house) == 'table' and (house.id == propertyId or house.propertyid == propertyId)) then
                return true
            end
        end
        return false
    end

    function Housing.HasAccess(src, propertyId)
        if Housing.IsOwner(src, propertyId) then return true end
        if exports.loaf_housing.HasKey then
            return exports.loaf_housing:HasKey(src, propertyId) == true
        end
        return false
    end
else
    function Housing.IsInside()
        if exports.loaf_housing.InHouse then
            return exports.loaf_housing:InHouse() == true
        end
        return LocalPlayer.state.inHouse == true
    end

    function Housing.GetCurrentProperty()
        if exports.loaf_housing.CurrentHouse then
            return exports.loaf_housing:CurrentHouse()
        end
        return LocalPlayer.state.currentHouse
    end
end

return Housing