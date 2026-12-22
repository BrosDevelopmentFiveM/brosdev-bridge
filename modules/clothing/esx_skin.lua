local Clothing = {}

if IsDuplicityVersion() then
    local function sqlReady()
        return GetResourceState('oxmysql') == 'started'
    end

    function Clothing.GetSavedSkin(src)
        if not sqlReady() then return nil end
        local id = Bridge and Bridge.Framework and Bridge.Framework.GetIdentifier and Bridge.Framework.GetIdentifier(src)
        if not id then return nil end
        local skin = exports.oxmysql:scalar_async('SELECT skin FROM users WHERE identifier = ? LIMIT 1', { id })
        return skin and json.decode(skin) or nil
    end

    function Clothing.GetOutfits()
        return {}
    end
else
    function Clothing.GetAppearance()
        local p = promise.new()
        TriggerEvent('skinchanger:getSkin', function(skin)
            p:resolve(skin or {})
        end)
        return Citizen.Await(p)
    end

    function Clothing.SetAppearance(appearance)
        if not appearance then return end
        TriggerEvent('skinchanger:loadSkin', appearance)
    end

    function Clothing.OpenMenu()
        TriggerEvent('esx_skin:openSaveableMenu')
    end

    function Clothing.ReloadSkin()
        if GetResourceState('es_extended') == 'started' then
            local ESX = exports['es_extended']:getSharedObject()
            ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                if skin then TriggerEvent('skinchanger:loadSkin', skin) end
            end)
        end
    end
end

return Clothing