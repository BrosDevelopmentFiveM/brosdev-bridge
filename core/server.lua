Bridge = Bridge or { Config = Config }
local activeLogging = nil

local function loadLoggingAdapter(adapterName)
    if not adapterName or adapterName == 'none' then
        activeLogging = nil
        return
    end
    local chunk = LoadResourceFile('brosdev-bridge', ('modules/logging/%s.lua'):format(adapterName))
    if not chunk then return end
    local fn = load(chunk, ('@@brosdev-bridge/modules/logging/%s.lua'):format(adapterName))
    if not fn then return end
    local ok, mod = pcall(fn)
    if ok and type(mod) == 'table' then
        activeLogging = mod
    end
end

CreateThread(function()
    Wait(200)
    local detected = exports['brosdev-bridge']:GetDetected()
    if detected and detected.Logging then
        loadLoggingAdapter(detected.Logging)
    end
end)

AddEventHandler('brosdev-bridge:internal:updated', function(newDetected)
    if newDetected and newDetected.Logging then
        loadLoggingAdapter(newDetected.Logging)
    end
end)

RegisterNetEvent('brosdev-bridge:logging:server', function(event, msg, data)
    local src = source
    if activeLogging and activeLogging.Send then
        activeLogging.Send(src, event, msg, data)
    end
end)
