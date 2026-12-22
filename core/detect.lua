local Detected = {}
local ResourceLookup = {}

local function isResourceActive(resName)
    local state = GetResourceState(resName)
    return state == 'started' or state == 'starting'
end

for category, list in pairs(Config.Priority) do
    for _, entry in ipairs(list) do
        ResourceLookup[entry.resource] = category
    end
end
ResourceLookup['ox_lib'] = 'OxLib'

local function detectCategory(category)
    local configured = Config.Adapters[category]
    if configured and configured ~= 'auto' then
        return configured
    end

    local priorityList = Config.Priority[category]
    if priorityList then
        for _, entry in ipairs(priorityList) do
            if isResourceActive(entry.resource) then
                return entry.adapter
            end
        end
    end

    return Config.Fallbacks[category] or 'none'
end

local function detectOxLib()
    if Config.UseOxLib == true then return true end
    if Config.UseOxLib == false then return false end
    return isResourceActive('ox_lib')
end

local function runDetection(triggerEvent)
    local changed = false
    local oxState = detectOxLib()
    if Detected._ox_lib ~= oxState then
        Detected._ox_lib = oxState
        changed = true
    end

    for category, _ in pairs(Config.Adapters) do
        local found = detectCategory(category)
        if Detected[category] ~= found then
            Detected[category] = found
            changed = true
        end
    end

    if changed and triggerEvent then
        TriggerEvent('brosdev-bridge:internal:updated', Detected)
    end

    return changed
end

runDetection(false)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then return end
    if ResourceLookup[resourceName] then
        local changed = runDetection(true)
        if changed and Config.Debug then
            print(('[brosdev-bridge] Late resource started (%s) -> Re-bound adapters.'):format(resourceName))
        end
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName == GetCurrentResourceName() then return end
    if ResourceLookup[resourceName] then
        SetTimeout(50, function()
            local changed = runDetection(true)
            if changed and Config.Debug then
                print(('[brosdev-bridge] Resource stopped (%s) -> Re-bound adapters.'):format(resourceName))
            end
        end)
    end
end)

if IsDuplicityVersion() then
    CreateThread(function()
        Wait(1000)
        runDetection(true)

        print('^5====================================================^0')
        print('^5[brosdev-bridge]^0 v' .. (GetResourceMetadata(GetCurrentResourceName(), 'version', 0) or '1.0.0') .. ' ^2Initialized^0')
        print(('  ^7ox_lib    :^0 %s'):format(Detected._ox_lib and '^2Active^0' or '^3Disabled (Built-in Fallback)^0'))
        print(('  ^7Framework :^0 ^3%s^0'):format(Detected.Framework))
        print(('  ^7Inventory :^0 ^3%s^0'):format(Detected.Inventory))
        print(('  ^7Target    :^0 ^3%s^0'):format(Detected.Target))
        print(('  ^7Notify    :^0 ^3%s^0'):format(Detected.Notify))
        print(('  ^7Clothing  :^0 ^3%s^0'):format(Detected.Clothing))
        print(('  ^7Keys/Fuel :^0 ^3%s^0 / ^3%s^0'):format(Detected.Keys, Detected.Fuel))
        print('^5====================================================^0')
    end)
end


exports('GetDetected', function()
    return Detected
end)

exports('GetConfig', function()
    return Config
end)

exports('HasOxLib', function()
    return Detected._ox_lib == true
end)

exports('RefreshDetection', function()
    return runDetection(true)
end)