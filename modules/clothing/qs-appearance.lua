local Clothing = {}

if IsDuplicityVersion() then
    function Clothing.GetSavedSkin(src)
        if not (Bridge and Bridge.SQL and Bridge.SQL.IsReady()) then return nil end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return nil end
        if GetResourceState('es_extended') == 'started' then
            local skin = Bridge.SQL.Scalar('SELECT skin FROM users WHERE identifier = ? LIMIT 1', { id })
            return Bridge.Utils.SafeJsonDecode(skin)
        end
        local skin = Bridge.SQL.Scalar('SELECT skin FROM playerskins WHERE citizenid = ? AND active = 1 LIMIT 1', { id })
        return Bridge.Utils.SafeJsonDecode(skin)
    end

    function Clothing.GetOutfits(src)
        if not (Bridge and Bridge.SQL and Bridge.SQL.IsReady()) then return {} end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return {} end
        return Bridge.SQL.Query('SELECT id, outfitname AS name, model, components, props FROM player_outfits WHERE citizenid = ?', { id }) or {}
    end
else
    function Clothing.GetAppearance(ped)
        local ok, res = pcall(function() return exports['qs-appearance']:getPedAppearance(ped or PlayerPedId()) end)
        return ok and res or nil
    end

    function Clothing.SetAppearance(appearance, ped)
        if not appearance then return end
        local target = ped or PlayerPedId()
        if target == PlayerPedId() then
            local ok = pcall(function() exports['qs-appearance']:setPlayerAppearance(appearance) end)
            if ok then return end
        end
        pcall(function() exports['qs-appearance']:setPedAppearance(target, appearance) end)
    end

    function Clothing.OpenMenu(mode)
        if mode == 'wardrobe' or mode == 'outfit' then
            TriggerEvent('illenium-appearance:client:openOutfitMenu')
            return
        end
        exports['qs-appearance']:startPlayerCustomization(function(appearance)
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