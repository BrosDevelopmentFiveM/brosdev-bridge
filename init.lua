local BRIDGE_RES = 'brosdev-bridge'

if GetResourceState(BRIDGE_RES) ~= 'started' and GetResourceState(BRIDGE_RES) ~= 'starting' then
    error(('[%s] Dependency "%s" must be started before this resource!'):format(GetCurrentResourceName(), BRIDGE_RES))
end

Bridge = Bridge or {}
Bridge._loaded = {}
Bridge._isServer = IsDuplicityVersion()
Bridge.Config = exports[BRIDGE_RES]:GetConfig()
Bridge.Detected = exports[BRIDGE_RES]:GetDetected()
Bridge.HasOxLib = exports[BRIDGE_RES]:HasOxLib()

local CategoryFolders = {
    Framework = 'framework',
    Inventory = 'inventory',
    Target    = 'target',
    Notify    = 'ui/notify',
    TextUI    = 'ui/textui',
    Progress  = 'ui/progress',
    Menu      = 'ui/menu',
    Minigame  = 'ui/minigame',
    Keys      = 'vehicles/keys',
    Fuel      = 'vehicles/fuel',
    Garage    = 'vehicles/garage',
    Clothing  = 'clothing',
    Dispatch  = 'dispatch',
    Banking   = 'economy/banking',
    Billing   = 'economy/billing',
    Medical   = 'medical',
    Doorlock  = 'doorlock',
    Licenses  = 'licenses',
    Phone     = 'phone',
    Housing   = 'housing',
    Gangs     = 'gangs',
    Prison    = 'prison',
    Weather   = 'weather',
    Voice     = 'voice',
    Logging   = 'logging',
}

local function loadBridgeFile(relPath)
    local chunk = LoadResourceFile(BRIDGE_RES, relPath)
    if not chunk then return nil end

    local fn, err = load(chunk, ('@@%s/%s'):format(BRIDGE_RES, relPath))
    if not fn then
        print(('^1[%s -> brosdev-bridge] Syntax error in %s: %s^0'):format(GetCurrentResourceName(), relPath, tostring(err)))
        return nil
    end

    local ok, res = pcall(fn)
    if not ok then
        print(('^1[%s -> brosdev-bridge] Runtime error in %s: %s^0'):format(GetCurrentResourceName(), relPath, tostring(res)))
        return nil
    end

    return res
end

local function createSafeModule(category)
    return setmetatable({}, {
        __index = function(_, fnName)
            return function()
                if Bridge.Config and Bridge.Config.Debug then
                    print(('^3[brosdev-bridge] %s.%s called, but no active adapter is loaded.^0'):format(category, fnName))
                end
                return nil
            end
        end
    })
end

local function loadCategory(category, adapterName)
    local folder = CategoryFolders[category]
    if not folder or not adapterName or adapterName == 'none' then
        Bridge[category] = createSafeModule(category)
        Bridge._loaded[category] = 'none'
        return
    end

    local resolvedName = adapterName
    local path = ('modules/%s/%s.lua'):format(folder, adapterName)
    local mod = loadBridgeFile(path)

    if not mod then
        local fallbackName = Bridge.Config.Fallbacks[category]
        if fallbackName and fallbackName ~= adapterName and fallbackName ~= 'none' then
            mod = loadBridgeFile(('modules/%s/%s.lua'):format(folder, fallbackName))
            if mod then
                resolvedName = fallbackName
            end
        end
    end

    Bridge[category] = mod or createSafeModule(category)
    Bridge._loaded[category] = mod and resolvedName or 'none'
end

local function loadCoreHelpers()
    Bridge.Callback = loadBridgeFile('core/callbacks.lua') or createSafeModule('Callback')
    Bridge.Utils    = loadBridgeFile('core/utils.lua') or {}

    if Bridge._isServer then
        Bridge.SQL = loadBridgeFile('core/sql.lua') or createSafeModule('SQL')
    end
end

local function initAll()
    Bridge.Detected = exports[BRIDGE_RES]:GetDetected()
    Bridge.HasOxLib = exports[BRIDGE_RES]:HasOxLib()
    loadCoreHelpers()

    for category, _ in pairs(CategoryFolders) do
        loadCategory(category, Bridge.Detected[category])
    end

    Bridge.Log = Bridge.Logging
end

initAll()

AddEventHandler('brosdev-bridge:internal:updated', function(newDetected)
    Bridge.Detected = newDetected
    Bridge.HasOxLib = exports[BRIDGE_RES]:HasOxLib()

    for category, _ in pairs(CategoryFolders) do
        if Bridge._loaded[category] ~= newDetected[category] then
            loadCategory(category, newDetected[category])
        end
    end

    Bridge.Log = Bridge.Logging
end)