local Clothing = {}

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Clothing.GetSavedSkin(src)
        if not sqlReady() then return nil end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return nil end
        if GetResourceState('es_extended') == 'started' then
            local skin = exports.oxmysql:scalar_async('SELECT skin FROM users WHERE identifier = ? LIMIT 1', { id })
            return skin and json.decode(skin) or nil
        end
        local skin = exports.oxmysql:scalar_async('SELECT skin FROM playerskins WHERE citizenid = ? AND active = 1 LIMIT 1', { id })
        return skin and json.decode(skin) or nil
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
        if GetResourceState('skinchanger') == 'started' then
            local p = promise.new()
            TriggerEvent('skinchanger:getSkin', function(skin)
                p:resolve(skin or readNativePed(ped or PlayerPedId()))
            end)
            return Citizen.Await(p)
        end
        return readNativePed(ped or PlayerPedId())
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if appearance.components then
            applyNativePed(target, appearance)
        elseif GetResourceState('skinchanger') == 'started' then
            TriggerEvent('skinchanger:loadSkin', appearance)
        end
    end

    function Clothing.OpenMenu(mode)
        if mode == 'wardrobe' or mode == 'outfit' then
            TriggerEvent('codem-apperance:OpenWardrobe')
        else
            TriggerEvent('codem-appearance:OpenMenu', mode or 'clothing')
        end
    end

    function Clothing.ReloadSkin()
        TriggerEvent('codem-appearance:reloadSkin')
    end
end

return Clothing