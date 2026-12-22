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

    function Clothing.GetOutfits(src)
        if not sqlReady() then return {} end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        return exports.oxmysql:query_async('SELECT id, outfitname AS name, model, components, props FROM player_outfits WHERE citizenid = ?', { id }) or {}
    end
else
    function Clothing.GetAppearance(ped)
        return exports['illenium-appearance']:getPedAppearance(ped or PlayerPedId())
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if target == PlayerPedId() then
            exports['illenium-appearance']:setPlayerAppearance(appearance)
        else
            exports['illenium-appearance']:setPedAppearance(target, appearance)
        end
    end

    function Clothing.OpenMenu(mode)
        if mode == 'wardrobe' or mode == 'outfit' then
            TriggerEvent('illenium-appearance:client:openOutfitMenu')
            return
        end
        exports['illenium-appearance']:startPlayerCustomization(function(appearance)
            if appearance then
                TriggerServerEvent('illenium-appearance:server:saveAppearance', appearance)
            end
        end, {
            ped = mode == 'ped',
            headBlend = mode == 'creator',
            faceFeatures = mode == 'creator',
            headOverlays = mode == 'barber' or mode == 'creator',
            components = not mode or mode == 'clothing' or mode == 'creator',
            props = not mode or mode == 'clothing' or mode == 'creator',
            tattoos = mode == 'tattoo',
        })
    end

    function Clothing.ReloadSkin()
        TriggerEvent('illenium-appearance:client:reloadSkin')
    end
end

return Clothing