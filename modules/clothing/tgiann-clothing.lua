local Clothing = {}

if IsDuplicityVersion() then
    function Clothing.GetSavedSkin(src)
        if not (Bridge and Bridge.SQL and Bridge.SQL.IsReady()) then return nil end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return nil end
        local skin = Bridge.SQL.Scalar('SELECT skin FROM tgiann_skin WHERE citizenid = ? LIMIT 1', { id })
        if skin then return Bridge.Utils.SafeJsonDecode(skin) end
        if GetResourceState('es_extended') == 'started' then
            skin = Bridge.SQL.Scalar('SELECT skin FROM users WHERE identifier = ? LIMIT 1', { id })
            return Bridge.Utils.SafeJsonDecode(skin)
        end
        skin = Bridge.SQL.Scalar('SELECT skin FROM playerskins WHERE citizenid = ? AND active = 1 LIMIT 1', { id })
        return Bridge.Utils.SafeJsonDecode(skin)
    end

    function Clothing.GetOutfits()
        return {}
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
        local ok, res = pcall(function() return exports['tgiann-clothing']:GetSkinData() end)
        if ok and res then return res end
        return readNativePed(target)
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if appearance.components then
            applyNativePed(target, appearance)
        else
            TriggerEvent('tgiann-clothing:client:loadPedClothing', appearance, target)
        end
    end

    function Clothing.OpenMenu(mode)
        if mode == 'wardrobe' or mode == 'outfit' then
            TriggerEvent('tgiann-clothing:openWardrobe')
        else
            pcall(function() exports['tgiann-clothing']:openMenu({ allowedMenus = { [mode or 'clothing'] = true } }) end)
        end
    end

    function Clothing.ReloadSkin()
        TriggerEvent('tgiann-clothing:client:reloadSkin')
    end
end

return Clothing