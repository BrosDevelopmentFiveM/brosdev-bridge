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
    function Clothing.GetAppearance(ped)
        return exports['fivem-appearance']:getPedAppearance(ped or PlayerPedId())
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if target == PlayerPedId() then
            exports['fivem-appearance']:setPlayerAppearance(appearance)
        else
            exports['fivem-appearance']:setPedAppearance(target, appearance)
        end
    end

    function Clothing.OpenMenu(mode)
        exports['fivem-appearance']:startPlayerCustomization(function(appearance)
            if appearance then
                if GetResourceState('es_extended') == 'started' then
                    TriggerServerEvent('esx_skin:save', json.encode(appearance))
                else
                    TriggerServerEvent('fivem-appearance:server:saveAppearance', appearance)
                end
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
        TriggerEvent('fivem-appearance:client:reloadSkin')
    end
end

return Clothing