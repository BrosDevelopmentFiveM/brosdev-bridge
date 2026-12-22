local Clothing = {}

if IsDuplicityVersion() then
    function Clothing.GetSavedSkin()
        return nil
    end

    function Clothing.GetOutfits()
        return {}
    end
else
    function Clothing.GetAppearance(ped)
        local target = ped or PlayerPedId()
        local components, props = {}, {}
        for i = 0, 11 do
            components[i] = {
                drawable = GetPedDrawableVariation(target, i),
                texture = GetPedTextureVariation(target, i),
            }
        end
        for _, propId in ipairs({ 0, 1, 2, 6, 7 }) do
            props[propId] = {
                drawable = GetPedPropIndex(target, propId),
                texture = GetPedPropTextureIndex(target, propId),
            }
        end
        return { model = GetEntityModel(target), components = components, props = props }
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        for id, comp in pairs(appearance.components or {}) do
            SetPedComponentVariation(target, tonumber(id), comp.drawable or 0, comp.texture or 0, 0)
        end
        for id, prop in pairs(appearance.props or {}) do
            local pId = tonumber(id)
            if (prop.drawable or -1) == -1 then
                ClearPedProp(target, pId)
            else
                SetPedPropIndex(target, pId, prop.drawable, prop.texture or 0, true)
            end
        end
    end

    function Clothing.OpenMenu() end
    function Clothing.ReloadSkin() end
end

return Clothing