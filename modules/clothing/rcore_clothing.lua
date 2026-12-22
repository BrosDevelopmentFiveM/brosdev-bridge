local Clothing = {}

if IsDuplicityVersion() then
    function Clothing.GetSavedSkin(src)
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return nil end
        local ok, skin = pcall(function() return exports['rcore_clothing']:getSkinByIdentifier(id) end)
        if ok and skin then return skin end
        if not (Bridge and Bridge.SQL and Bridge.SQL.IsReady()) then return nil end
        if GetResourceState('es_extended') == 'started' then
            local raw = Bridge.SQL.Scalar('SELECT skin FROM users WHERE identifier = ? LIMIT 1', { id })
            return Bridge.Utils.SafeJsonDecode(raw)
        end
        local raw = Bridge.SQL.Scalar('SELECT skin FROM playerskins WHERE citizenid = ? AND active = 1 LIMIT 1', { id })
        return Bridge.Utils.SafeJsonDecode(raw)
    end

    function Clothing.GetOutfits(src)
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        local ok, outfits = pcall(function() return exports['rcore_clothing']:getOutfitsByIdentifier(id) end)
        return (ok and outfits) or {}
    end
else
    local function readNativePed(ped)
        local components, props = {}, {}
        for i = 0, 11 do
            components[i] = {
                drawable = GetPedDrawableVariation(ped, i),
                texture = GetPedTextureVariation(ped, i),
            }
        end
        for _, propId in ipairs({ 0, 1, 2, 6, 7 }) do
            props[propId] = {
                drawable = GetPedPropIndex(ped, propId),
                texture = GetPedPropTextureIndex(ped, propId),
            }
        end
        return { model = GetEntityModel(ped), components = components, props = props }
    end

    local function applyNativePed(ped, data)
        for id, comp in pairs(data.components or {}) do
            SetPedComponentVariation(ped, tonumber(id), comp.drawable or 0, comp.texture or 0, 0)
        end
        for id, prop in pairs(data.props or {}) do
            local pId = tonumber(id)
            if (prop.drawable or -1) == -1 then
                ClearPedProp(ped, pId)
            else
                SetPedPropIndex(ped, pId, prop.drawable, prop.texture or 0, true)
            end
        end
    end

    function Clothing.GetAppearance(ped)
        local target = ped or PlayerPedId()
        local ok, res = pcall(function() return exports['rcore_clothing']:getPedSkin(target) end)
        if ok and res then return res end
        return readNativePed(target)
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if appearance.components and not appearance.outfit then
            applyNativePed(target, appearance)
        else
            pcall(function() exports['rcore_clothing']:setPedSkin(target, appearance) end)
        end
    end

    function Clothing.OpenMenu(mode)
        if mode == 'wardrobe' or mode == 'outfit' then
            TriggerEvent('rcore_clothing:openChangingRoom')
        else
            local ok = pcall(function() exports['rcore_clothing']:openMenu(mode or 'clothing') end)
            if not ok then
                TriggerEvent('rcore_clothing:openChangingRoom')
            end
        end
    end

    function Clothing.ReloadSkin()
        TriggerEvent('rcore_clothing:reloadSkin')
    end
end

return Clothing